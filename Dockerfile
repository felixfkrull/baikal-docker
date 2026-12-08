FROM alpine:3.24

ENV VERSION 0.13.1

RUN apk update && apk add nginx
RUN mkdir -p /run/nginx

RUN wget -O baikal.zip  https://github.com/sabre-io/Baikal/releases/download/${VERSION}/baikal-${VERSION}.zip
RUN unzip baikal.zip -d /var/www && rm -f baikal.zip

RUN chown -R nobody:nobody /var/www/baikal/Specific
RUN chown -R nobody:nobody /var/www/baikal/config

RUN apk add \
    php85 \
    php85-fpm \
    php85-session \
    php85-openssl \
    php85-pdo \
    php85-pdo_sqlite \
    php85-mysqli \
    php85-pdo_mysql \
    php85-ctype \
    php85-dom \
    php85-mbstring \
    php85-xmlwriter \
    php85-xmlreader

EXPOSE 80

ENTRYPOINT ["/entrypoint.sh"]

COPY ./nginx.conf /etc/nginx/nginx.conf
COPY ./entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh
