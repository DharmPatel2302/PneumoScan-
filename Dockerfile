FROM python:3.10-slim

# Install system dependencies for OpenCV
RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    wget \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy backend requirements and install
COPY backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all project source files
COPY backend/ ./backend/
COPY utils/ ./utils/
COPY model/ ./model/

# Download model weights at build time from Hugging Face Hub
# Replace YOUR_HF_USERNAME with your actual HF username after uploading
RUN mkdir -p model && \
    wget -q "https://huggingface.co/DharmPatel2302/PneumoScan-DenseNet121/resolve/main/final_model.pt" \
    -O model/final_model.pt

# Expose port 7860 (required by HF Spaces)
EXPOSE 7860

# Start FastAPI on port 7860
CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "7860"]
