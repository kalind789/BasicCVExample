# Start from a small, official Python Image
FROM python:3.11-slim

# Make Python/Docker behave nicely
ENV PYTHONDONTWRITEBYTECODE = 1 \
    PYTHONUNBUFFERED = 1 \
    PIP_NO_CACHE_DIR=1


# Create and use a working directory in the container
WORKDIR /app

# Copy only requriements first 
COPY requriements.txt .

# Install the python dependencies
RUN pip install --upgrade pip && pip install -r requriements.txt

# Pre-download the model weights at build tiem to avoid runtime cold-starts
