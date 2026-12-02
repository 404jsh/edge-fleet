FROM alpine:3.20 AS build
RUN apk add --no-cache wget unzip
RUN wget -q https://github.com/XTLS/Xray-core/releases/download/v25.8.3/Xray-linux-64.zip -O /tmp/xray.zip \
    && unzip -o /tmp/xray.zip -d /tmp/xray
FROM alpine:3.20
RUN apk add --no-cache nginx
COPY --from=build /tmp/xray/xray /usr/local/bin/xray
COPY entrypoint.sh /entrypoint.sh
COPY nginx.conf /etc/nginx/nginx.conf
RUN chmod +x /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
