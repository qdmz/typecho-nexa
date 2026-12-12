FROM alpine:3.20
ENV TYPECHO_INSTALL=1 \
    TYPECHO_DB_ADAPTER=Pdo_SQLite \
    TYPECHO_DB_FILE=/app/usr/typecho.db \
    TYPECHO_USER_NAME=admin \
    TYPECHO_USER_MAIL=qdmzhost@gmail.com \
    TYPECHO_SITE_URL=https://typecho-nexa.nexaclouds.online
RUN apk add --no-cache bash curl unzip php82 php82-pdo php82-pdo_sqlite php82-sqlite3 php82-mbstring php82-curl php82-session php82-tokenizer php82-xml php82-dom php82-simplexml php82-xmlwriter php82-xmlreader php82-ctype php82-fileinfo php82-openssl \
 && ln -s /usr/bin/php82 /usr/bin/php \
 && mkdir -p /app \
 && curl -fsSL https://github.com/typecho/typecho/releases/download/v1.3.0/typecho.zip -o /tmp/typecho.zip \
 && unzip -q /tmp/typecho.zip -d /app \
 && curl -fsSL https://raw.githubusercontent.com/typecho/Dockerfile/main/scripts/init.sh -o /bin/init_typecho \
 && sed -i 's/<shell>/bash/' /bin/init_typecho \
 && sed -i 's/0.0.0.0:80/0.0.0.0:${PORT:-3000}/' /bin/init_typecho \
 && chmod +x /bin/init_typecho \
 && (id www-data >/dev/null 2>&1 || adduser -S -D -H www-data) \
 && chown -R www-data /app \
 && rm -rf /tmp/typecho.zip /var/cache/apk/*
EXPOSE 3000
CMD ["init_typecho", "cli"]
