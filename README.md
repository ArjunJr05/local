# CIDAN Railway Lightweight LLM (`Qwen2.5-3B-Instruct` Q4_K_M)

Self-hosted OpenAI-compatible LLM server using `llama.cpp` (`Qwen2.5-3B-Instruct` Q4_K_M, ~2.1 GB) for CPU-only deployment on **Railway**.

## 1. Deploy to Railway

1. Create a new GitHub repository (e.g. `cidan-railway-llm`) and push this folder:
   ```powershell
   cd E:\cidan-railway-llm
   git init
   git add .
   git commit -m "init: railway llama.cpp server with Qwen2.5-3B-Instruct"
   git branch -M main
   git remote add origin https://github.com/<your-username>/cidan-railway-llm.git
   git push -u origin main
   ```
2. Open **[Railway](https://railway.app)** -> **New Project** -> **Deploy from GitHub repo** -> select `cidan-railway-llm`.
3. Under **Variables** in Railway, optionally add:
   - `LLM_API_KEY` = `your-secret-token` (recommended so only your backend can call it)
   - `THREADS` = `4` (match your Railway vCPU count)
   - `CTX_SIZE` = `4096`
4. Ensure your Railway service plan has at least **4 GB RAM** (the model uses ~2.5 GB RAM).
5. Under **Settings -> Networking**, click **Generate Domain** (e.g. `https://cidan-railway-llm-production.up.railway.app`).

## 2. Test the Live Endpoint

```powershell
curl https://<your-railway-domain>/health
```
Expected: `{"status":"ok"}`

Test chat completion:
```powershell
curl https://<your-railway-domain>/v1/chat/completions `
  -H "Content-Type: application/json" `
  -H "Authorization: Bearer <your-LLM_API_KEY>" `
  -d '{"model":"qwen2.5-3b-instruct","messages":[{"role":"user","content":"Say hello in JSON"}],"max_tokens":50}'
```

## 3. Connect to `virtusa-agent` on Render (Automatic Fallback)

In **Render Dashboard -> `virtusa-agent` -> Environment**, add:
- `RAILWAY_LLM_BASE_URL` = `https://<your-railway-domain>/v1`
- `RAILWAY_LLM_API_KEY` = `<your-LLM_API_KEY>` (if set in Railway)
- `RAILWAY_LLM_MODEL` = `qwen2.5-3b-instruct`

`virtusa-agent` will use **Groq** (4 rotating keys) as primary and automatically fall back to your **Railway LLM** if all Groq keys are rate-limited.
