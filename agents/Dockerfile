FROM debian:bookworm-slim

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && apt-get install -y \
    bash \
    jq \
    curl \
    netcat-openbsd \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Claude Code using the official installer
RUN curl -fsSL https://claude.ai/install.sh | bash

# Add Claude to PATH (installer typically puts it in ~/.local/bin or /usr/local/bin)
ENV PATH="/root/.local/bin:${PATH}"

# Set working directory
WORKDIR /workspace

# Default to bash
CMD ["/bin/bash"]
