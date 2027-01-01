FROM debian:latest

LABEL maintainer="Iliya Badri"

USER root

COPY --chown=root:root ./root/etc/apt/sources.list.d/debian.sources /etc/apt/sources.list.d/debian.sources

RUN apt-get update && \
    apt-get install -y curl ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /opt/app

WORKDIR /opt/app/

COPY --chown=root:root ./root/opt/app/start.sh /opt/app/start.sh
COPY --chown=root:root ./root/opt/app/socksproxy /opt/app/socksproxy

RUN chown -R root:root /opt/app/ && \
    find /opt/app/ -type f -exec chmod 660 {} + && \
    find /opt/app/ -type d -exec chmod 770 {} + && \
    chmod -R 770 /opt/app/start.sh && \
    chmod -R 770 /opt/app/socksproxy

ENTRYPOINT ["/opt/app/start.sh"]