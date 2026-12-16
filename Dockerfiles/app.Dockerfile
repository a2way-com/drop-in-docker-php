FROM php:8.5.13-fpm-alpine3.25
ARG UID
RUN apk add --no-cache shadow
RUN usermod -u $UID www-data && groupmod -g $UID www-data
RUN apk add --no-cache sudo
RUN echo "www-data ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers
RUN apk add --no-cache composer
RUN docker-php-ext-install pdo_mysql
RUN apk add --no-cache npm
RUN apk add --no-cache make
