FROM joyqi/typecho:1.3.0-php8.2-cli-alpine
ENV TYPECHO_INSTALL=1 \
    TYPECHO_DB_ADAPTER=Pdo_SQLite \
    TYPECHO_DB_FILE=/app/usr/typecho.db \
    TYPECHO_USER_NAME=admin \
    TYPECHO_USER_MAIL=qdmzhost@gmail.com \
    TYPECHO_SITE_URL=https://typecho-nexa.nexaclouds.online
RUN sed -i 's/0.0.0.0:80/0.0.0.0:${PORT:-3000}/' /bin/init_typecho
EXPOSE 3000
CMD ["init_typecho", "cli"]
