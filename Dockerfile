FROM runpod/worker-comfyui:5.10.0-base

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Создаём папки под компоненты FLUX
RUN mkdir -p \
    /comfyui/models/unet \
    /comfyui/models/clip \
    /comfyui/models/vae

# 1. Основная модель FLUX.1 Kontext (FP8 scaled)
RUN wget -q --show-progress \
    -O /comfyui/models/unet/flux1-dev-kontext_fp8_scaled.safetensors \
    "https://huggingface.co/Comfy-Org/flux1-kontext-dev_ComfyUI/resolve/main/split_files/diffusion_models/flux1-dev-kontext_fp8_scaled.safetensors"

# 2. Текстовые энкодеры (CLIP-L + T5-XXL FP8)
RUN wget -q --show-progress \
    -O /comfyui/models/clip/clip_l.safetensors \
    "https://huggingface.co/Comfy-Org/flux1_text_encoders/resolve/main/clip_l.safetensors"

RUN wget -q --show-progress \
    -O /comfyui/models/clip/t5xxl_fp8_e4m3fn_scaled.safetensors \
    "https://huggingface.co/Comfy-Org/flux1_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors"

# 3. VAE
RUN wget -q --show-progress \
    -O /comfyui/models/vae/ae.safetensors \
    "https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors"
