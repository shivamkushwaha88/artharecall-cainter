# Dockerfile for ArthaRecall • heyartha.com Exam Preparation Engine
FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy dependency specifications
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source and database
COPY . .

# Enforce zero-disk key isolation & stateless web runtime
ENV ARTHARECALL_SHARED_DEPLOY=1

# Expose default port (cloud hosts like Render/Railway override via $PORT)
EXPOSE 8501

# Healthcheck
HEALTHCHECK CMD sh -c 'curl --fail http://localhost:${PORT:-8501}/api/health || exit 1'

# Launch FastAPI SSR + Prismatic Mobile PWA in production mode (single worker fits 512MB tier)
CMD ["sh", "-c", "uvicorn api:app --host 0.0.0.0 --port ${PORT:-8501} --workers 1"]
