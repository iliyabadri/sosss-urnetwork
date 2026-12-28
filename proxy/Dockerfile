FROM debian:latest

LABEL maintainer="Iliya Badri"

USER root

COPY --chown=root:root ./root/etc/apt/sources.list.d/debian.sources /etc/apt/sources.list.d/debian.sources

RUN apt-get update && \
    apt-get install -y curl ca-certificates golang-go && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /opt/app
    
COPY --chown=root:root ./root/opt/app/connect /opt/app/connect
COPY --chown=root:root ./root/opt/app/glog /opt/app/glog
COPY --chown=root:root ./root/opt/app/gvisor /opt/app/gvisor
COPY --chown=root:root ./root/opt/app/proxy /opt/app/proxy
COPY --chown=root:root ./root/opt/app/quic-go /opt/app/quic-go
COPY --chown=root:root ./root/opt/app/userwireguard /opt/app/userwireguard

WORKDIR /opt/app/

RUN GOPROXY=https://go.iranserver.com/repository/go/ go -C ./proxy/socks mod tidy && \
    GOPROXY=https://go.iranserver.com/repository/go/ go -C ./proxy/socks mod download && \
    GOPROXY=https://go.iranserver.com/repository/go/ go -C ./proxy/socks build -o socksproxy . && \
    cp ./proxy/socks/socksproxy ./socksproxy && \
    rm -drf ./connect/ ./glog/ ./gvisor/ ./proxy/ ./quic-go/ ./userwireguard/

COPY --chown=root:root ./root/opt/app/start.sh /opt/app/start.sh

RUN chown -R root:root /opt/app/ && \
    find /opt/app/ -type f -exec chmod 660 {} + && \
    find /opt/app/ -type d -exec chmod 770 {} + && \
    chmod -R 770 /opt/app/start.sh && \
    chmod -R 770 /opt/app/socksproxy

ENTRYPOINT ["/opt/app/start.sh"]