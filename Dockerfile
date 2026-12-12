FROM joyqi/typecho:1.3.0-php8.2-apache
ENV TYPECHO_INSTALL=1 \
    TYPECHO_DB_ADAPTER=Pdo_SQLite \
    TYPECHO_DB_FILE=/app/usr/typecho.db \
    TYPECHO_USER_NAME=admin \
    TYPECHO_USER_MAIL=qdmzhost@gmail.com \
    TYPECHO_SITE_URL=https://typecho-nexa.nexaclouds.online
RUN printf '%s\n' '#!/bin/sh' 'set -e' 'PORT="${PORT:-3000}"' 'sed -i "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf' 'sed -i "s/<VirtualHost \*:.*>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf' 'exec init_typecho apache' > /usr/local/bin/start.sh && chmod +x /usr/local/bin/start.sh
EXPOSE 3000
ENTRYPOINT ["/usr/local/bin/start.sh"]
