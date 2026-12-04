#!/bin/bash
set -e

echo "Installing Python dependencies..."
pip install -r backend/requirements.txt

echo "Downloading model weights from Hugging Face..."
mkdir -p model
wget -q "https://huggingface.co/dharmh06/PneumoScan-DenseNet121/resolve/main/final_model.pt" \
     -O model/final_model.pt

echo "Model downloaded successfully."
echo "Build complete."
