FROM python:3.14-slim

ENV PYTHONUNBUFFERED=1
WORKDIR /app

RUN pip install --no-cache-dir uv
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-project

COPY main.py ./
RUN mkdir -p /data

ENV BMS_STATE_FILE=/data/bms_state.json
CMD ["uv", "run", "--frozen", "main.py"]
