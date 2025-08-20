FROM n8nio/n8n:latest

USER root

COPY /app/requirements.txt /tmp/requirements.txt
RUN apk add --no-cache python3.12 py3-pip \
    && pip3 install --no-cache-dir -r /tmp/requirements.txt \
    && apk del py3-pip
