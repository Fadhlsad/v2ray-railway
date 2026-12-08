FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates
WORKDIR /app
RUN curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/download/v1.8.11/Xray-linux-64.zip && unzip xray.zip -d /usr/local/bin/ && rm xray.zip && chmod +x /usr/local/bin/xray
COPY config.json /app/config.json
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
CMD ["/app/entrypoint.sh"]
