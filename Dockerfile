FROM ghcr.io/astral-sh/uv:0.14.0-python3.15-trixie-slim
LABEL maintainer="Scott Gibb"

WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-cache

COPY --chmod=go=rX src/ src/
# Debian nobody with dialout access for serial devices.
USER 65534:20
ENTRYPOINT [".venv/bin/python"]
CMD ["-u", "src/Main.py"]
