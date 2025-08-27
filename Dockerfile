# Start from a small, official Python Image
FROM python:3.11-slim

# Make Python/Docker behave nicely
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

# Create and use a working directory in the container
WORKDIR /app

# Copy only requirements first 
COPY requirements.txt .

# Install the python dependencies
RUN pip install --upgrade pip && pip install -r requirements.txt

# Pre-download the model weights at build time to avoid runtime cold-starts
RUN python - <<'PY'
from torchvision.models import resnet18, ResNet18_Weights
resnet18(weights=ResNet18_Weights.IMAGENET1K_V1)
print("ResNet18 weights cached.")
PY

# App code
COPY . .

# Expose the PORT your server listens on
EXPOSE 8080

# Start the App
CMD ["sh", "-c", "uvicorn app:app --host 0.0.0.0 --port ${PORT:-8080}"]