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

# Expose default port (cloud hosts like Render/Railway override via $PORT)
EXPOSE 8501

# Healthcheck
HEALTHCHECK CMD sh -c 'curl --fail http://localhost:${PORT:-8501}/_stcore/health || exit 1'

# Launch Streamlit app in headless production mode
CMD ["sh", "-c", "streamlit run app.py --server.port=${PORT:-8501} --server.address=0.0.0.0 --server.headless=true"]
