# The base image is pinned by digest so a rebuild picks up a known Debian
# snapshot rather than whatever the floating tag resolved to at the time.
# Note that apt-get and pip still resolve at build time, so two builds of
# the same commit are not byte-identical.
FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY unifi_freeradius_sync.py ./
COPY sync.sh ./
RUN chmod +x sync.sh

CMD ["./sync.sh"]
