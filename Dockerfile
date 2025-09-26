FROM ollama/ollama:latest

# Copy a startup script that handles model download
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 11434

ENTRYPOINT []
CMD ["/start.sh"]