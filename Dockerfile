FROM ghcr.io/astral-sh/uv:0.13.9-python3.15-trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends 'git=1:2.47.*' \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
# Git needs the working tree alongside .git to detect local changes.
COPY . .
RUN uv sync --locked --no-dev --no-cache \
    && git config --system --add safe.directory /app \
    && chmod -R go+rX src
# Debian nobody with dialout access for serial devices.
USER 65534:20
RUN --network=none .venv/bin/python src/Main.py --version
ENTRYPOINT [".venv/bin/python", "-u", "src/Main.py"]
