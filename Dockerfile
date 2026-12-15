FROM alpine:3.20
RUN apk add --no-cache curl bash && curl -fsSL https://github.com/SagerNet/sing-box/releases/download/v1.11.15/sing-box-1.11.15-linux-amd64.tar.gz | tar -xz -C /tmp && mv /tmp/sing-box-1.11.15-linux-amd64/sing-box /usr/local/bin/ && chmod +x /usr/local/bin/sing-box
COPY entry.sh /entry.sh
RUN chmod +x /entry.sh
CMD ["/entry.sh"]
