---
title: PneumoScan Backend
emoji: 🫁
colorFrom: blue
colorTo: red
sdk: docker
pinned: false
---

# PneumoScan — FastAPI Backend

This is the FastAPI backend for PneumoScan, serving:
- `/predict` — DenseNet121 chest X-ray multi-disease detection + Grad-CAM
- `/chat` — PneumoBot AI assistant (Groq LLM)
- `/medvqa` — Medical Visual Question Answering (LLaVA-Med + LoRA)
- `/health` — Health check
