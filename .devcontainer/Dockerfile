FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
  bash \
  ca-certificates \
  curl \
  git \
  ripgrep \
  && rm -rf /var/lib/apt/lists/*

USER node
WORKDIR /workspace

RUN curl -fsSL https://raw.githubusercontent.com/taikoris/opcodedev-cli/main/install.sh | bash || true
ENV PATH="/home/node/.local/bin:${PATH}"
