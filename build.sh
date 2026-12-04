#!/bin/bash
set -e

echo "==> Installing CPU-only PyTorch (saves ~1.8GB vs default install)..."
pip install --no-cache-dir \
    torch==2.3.0+cpu \
    torchvision==0.18.0+cpu \
    --index-url https://download.pytorch.org/whl/cpu

echo "==> Installing remaining dependencies..."
pip install --no-cache-dir \
    fastapi==0.111.0 \
    "uvicorn[standard]==0.29.0" \
    python-multipart==0.0.9 \
    python-dotenv==1.0.1 \
    "numpy<2" \
    Pillow \
    opencv-python-headless \
    groq \
    transformers==4.40.0 \
    peft==0.10.0 \
    accelerate==0.29.3 \
    sentencepiece \
    einops

echo "==> Downloading model weights from Hugging Face..."
mkdir -p model
wget -q "https://huggingface.co/dharmh06/PneumoScan-DenseNet121/resolve/main/final_model.pt" \
     -O model/final_model.pt

echo "==> Build complete."
