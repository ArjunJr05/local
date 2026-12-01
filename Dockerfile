FROM ghcr.io/ggerganov/llama.cpp:server

WORKDIR /models

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    curl -fL -o /models/qwen2.5-3b-instruct-q4_k_m.gguf \
      https://huggingface.co/Qwen/Qwen2.5-3B-Instruct-GGUF/resolve/main/qwen2.5-3b-instruct-q4_k_m.gguf

ENV PORT=8080 \
    THREADS=4 \
    CTX_SIZE=4096

EXPOSE 8080

CMD ["sh", "-c", "exec /app/llama-server -m /models/qwen2.5-3b-instruct-q4_k_m.gguf --host 0.0.0.0 --port ${PORT:-8080} -c ${CTX_SIZE:-4096} -t ${THREADS:-4} --parallel 1 ${LLM_API_KEY:+--api-key $LLM_API_KEY}"]
