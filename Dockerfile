FROM tiangolo/uvicorn-gunicorn:python3.10

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      htop \
      libgl1 \
      libglib2.0-0 && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt
