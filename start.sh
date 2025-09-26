#!/bin/bash
ollama serve &
OLLAMA_PID=$!

# Wait for server to be ready
sleep 5

# Pull model if not exists
ollama pull mistral:latest
ollama pull llama3.1:8b
ollama pull qwen2.5-coder:7b

# Keep server running
wait $OLLAMA_PID