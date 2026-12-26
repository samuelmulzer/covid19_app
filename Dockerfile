FROM ghcr.io/astral-sh/uv:trixie

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync

COPY app.py .

CMD ["uv", "run", "streamlit", "run", "app.py"]
