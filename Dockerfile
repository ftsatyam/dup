FROM python:3.12-slim

WORKDIR /usr/src/app

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir uv

RUN uv venv --system-site-packages

COPY requirements.txt .

RUN uv pip install --python .venv/bin/python -r requirements.txt

COPY . .

CMD ["bash", "start.sh"]
