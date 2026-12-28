FROM python:3.13-slim-bookworm

ARG BLOG_UID=10001
ARG BLOG_GID=10001

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        ffmpeg \
        git \
        openssh-client \
        procps \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid "${BLOG_GID}" contentdemo \
    && useradd --uid "${BLOG_UID}" --gid "${BLOG_GID}" --home-dir /home/contentdemo --create-home contentdemo

WORKDIR /app

COPY requirements.txt /tmp/requirements.txt
RUN pip install --requirement /tmp/requirements.txt

# В CI используется код из образа. Compose монтирует поверх него рабочую копию.
COPY --chown=contentdemo:contentdemo . /app
RUN install -d -o contentdemo -g contentdemo /app/logs /app/data \
    && chown contentdemo:contentdemo /app \
    && python -m compileall -q scripts tg

USER contentdemo

CMD ["python", "scripts/review_bot.py"]
