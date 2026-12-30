FROM runpod/worker-comfyui:5.10.0-base

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Устанавливаем кастомную ноду IPAdapter Plus
RUN git clone https://github.com/cubiq/ComfyUI_IPAdapter_plus.git \
    /comfyui/custom_nodes/ComfyUI_IPAdapter_plus

# Создаём папки под все нужные модели
RUN mkdir -p \
    /comfyui/models/checkpoints \
    /comfyui/models/ipadapter \
    /comfyui/models/clip_vision

# 1. Основной 2D-чекпоинт
RUN wget -q --show-progress \
    -O /comfyui/models/checkpoints/animagine-xl-3.1.safetensors \
    "https://huggingface.co/cagliostrolab/animagine-xl-3.1/resolve/main/animagine-xl-3.1.safetensors"

# 2. Модель IP-Adapter Plus для SDXL
RUN wget -q --show-progress \
    -O /comfyui/models/ipadapter/ip-adapter-plus_sdxl_vit-h.safetensors \
    "https://huggingface.co/h94/IP-Adapter/resolve/main/sdxl_models/ip-adapter-plus_sdxl_vit-h.safetensors"

# 3. CLIP Vision энкодер (обязателен для работы IP-Adapter)
RUN wget -q --show-progress \
    -O /comfyui/models/clip_vision/CLIP-ViT-H-14-laion2B-s32B-b79K.safetensors \
    "https://huggingface.co/h94/IP-Adapter/resolve/main/models/image_encoder/model.safetensors"
