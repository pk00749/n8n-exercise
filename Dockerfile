FROM n8nio/n8n:latest

USER root
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.ustc.edu.cn/g' /etc/apk/repositories \
    && apk update \
    && apk add --no-cache python3 py3-pip \
    && python3 -m venv /opt/venv \
    && chown -R node:node /opt/venv

USER node
COPY /app/requirements.txt ./requirements.txt
RUN . /opt/venv/bin/activate \
    && pip install --upgrade pip -i https://pypi.tuna.tsinghua.edu.cn/simple/ \
    && python3 --version  \
    && pip3 install -r ./requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple/
