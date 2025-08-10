FROM nvidia/cuda:12.8.0-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive TZ=UTC

# Install apt helpers + deps
RUN apt-get update && \
    apt-get install -y software-properties-common gnupg curl git build-essential ninja-build ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Add deadsnakes PPA for Python 3.13
RUN add-apt-repository ppa:deadsnakes/ppa && \
    apt-get update && \
    apt-get install -y --no-install-recommends python3.13 python3.13-dev python3.13-venv python3-pip && \
    rm -rf /var/lib/apt/lists/*

# Ensure pip for Python 3.13
RUN python3.13 -m ensurepip --upgrade && \
    python3.13 -m pip install --upgrade pip setuptools wheel build

# Install matching PyTorch & flash_attn
RUN python3.13 -m pip install torch==2.7.0 --index-url https://download.pytorch.org/whl/cu128 && \
    python3.13 -m pip install \
      https://github.com/kingbri1/flash-attention/releases/download/v2.7.4.post1/\
flash_attn-2.7.4.post1+cu128torch2.7.0cxx11abiFALSE-cp313-cp313-linux_x86_64.whl

WORKDIR /workspace
