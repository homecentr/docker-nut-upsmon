FROM alpine:3.22

ENV UPSMON_CONF_PATH=/etc/nut-template/upsmon.conf

ADD https://github.com/siderolabs/talos/releases/download/v1.11.0/talosctl-linux-amd64 /usr/local/bin/talosctl 

COPY ./fs /

RUN apk add --no-cache nut=2.8.2-r2 curl=8.14.1-r2 && \
    chmod 0444 /etc/nut/* && \
    echo 0 > /run/upsmon.pid && \
    chmod 0666 /run/upsmon.pid && \
    cp -r /etc/nut /etc/nut-template && \
    chmod 0777 /entrypoint.sh && \
    chmod -R 0555 /etc/nut-template && \
    chown nut:nut /etc/nut && \
    chmod a+x /usr/local/bin/talosctl

USER nut

VOLUME [ "/etc/nut/" ]

ENTRYPOINT [ "ash", "/entrypoint.sh" ]