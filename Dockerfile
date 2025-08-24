FROM n8nio/n8n:latest

USER root

COPY /app/requirements.txt /tmp/requirements.txt
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.ustc.edu.cn/g' /etc/apk/repositories \
    && apk update \
    && apk add --no-cache python3 py3-pip \
    && python3 -m venv /opt/venv \
    && . /opt/venv/bin/activate \
    && pip install --upgrade pip \
    && python3 --version  \
    && pip3 install -r /tmp/requirements.txt
