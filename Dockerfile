FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libjpeg-dev \
    zlib1g-dev \
    libtiff-dev \
    libfreetype6-dev \
    liblcms2-dev \
    libwebp-dev \
    libolm-dev \
    libmagic1 \
    libcairo2-dev \
    libgdk-pixbuf-2.0-dev \
    librsvg2-dev \
    libpango1.0-dev \
    libffi-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*
    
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
