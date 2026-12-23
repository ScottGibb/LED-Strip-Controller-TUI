FROM ghcr.io/astral-sh/uv:0.13.9-python3.15-trixie-slim
LABEL maintainer="Scott Gibb"

WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-cache

COPY --chmod=go=rX src/ src/
USER nobody:dialout
ENTRYPOINT [".venv/bin/python"]
CMD ["-u", "src/Main.py"]
