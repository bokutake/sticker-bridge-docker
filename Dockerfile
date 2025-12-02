FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY stickerbridge/ ./stickerbridge/
COPY avatar.png .

# Create config directory
RUN mkdir -p /app/config

# Set environment variable for config path
ENV CONFIG_PATH=/app/config/config.yaml

# Create volume mount point for config
VOLUME /app/config

# Run the bot
CMD ["python", "stickerbridge/main.py"]
