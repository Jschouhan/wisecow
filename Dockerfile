FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/usr/games:${PATH}"

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    cowsay \
    fortune-mod \
    fortunes-min \
    netcat-openbsd \
    ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY wisecow.sh /app/wisecow.sh

RUN chmod +x /app/wisecow.sh && \
    useradd --system --create-home --shell /usr/sbin/nologin appuser && \
    chown -R appuser:appuser /app

USER appuser

EXPOSE 4499

CMD ["./wisecow.sh"]
