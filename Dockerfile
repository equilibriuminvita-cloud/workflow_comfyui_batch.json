# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.0-base

# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.0-base

# ----------------------------
# 1) (Opcional, mas recomendado) instalar custom nodes úteis
#    - comfyui-manager já vem no base, mas alguns templates precisam de nodes extras
#    - "ComfyUI-Custom-Scripts" (pysssss) costuma adicionar utilitários e nós práticos
# ----------------------------
WORKDIR /comfyui

RUN cd /comfyui/custom_nodes && \
    git clone https://github.com/pysssss/ComfyUI-Custom-Scripts.git || true

# ----------------------------
# 2) Baixar o modelo/checkpoint exigido pelo seu workflow
#    Seu workflow aponta para: RealVisXL_V4.safetensors
#    Ajuste MODEL_URL para o link direto do arquivo .safetensors
# ----------------------------
ARG MODEL_NAME="RealVisXL_V4.safetensors"
ARG MODEL_URL="PUT_DIRECT_MODEL_URL_HERE"

RUN mkdir -p /comfyui/models/checkpoints && \
    if [ "$MODEL_URL" != "PUT_DIRECT_MODEL_URL_HERE" ]; then \
      echo "Downloading model: $MODEL_NAME" && \
      wget -O "/comfyui/models/checkpoints/${MODEL_NAME}" "$MODEL_URL" ; \
    else \
      echo "MODEL_URL not set. Skipping model download. Make sure the checkpoint exists in /comfyui/models/checkpoints/"; \
    fi

# ----------------------------
# 3) Copiar inputs (inclui prompts.txt)
#    IMPORTANTÍSSIMO: coloque prompts.txt em ./input/prompts.txt no seu projeto
# ----------------------------
COPY input/ /comfyui/input/

# ----------------------------
# 4) (Opcional) Copiar o workflow para dentro do container, se sua plataforma usar isso
# ----------------------------
# COPY workflow_comfyui_batch.json /comfyui/workflow.json

# Pronto. A plataforma/entrypoint do runpod normalmente inicia o ComfyUI automaticamente.
