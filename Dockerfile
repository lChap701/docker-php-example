# syntax=docker/dockerfile:1
FROM php:8.5-apache AS final
#RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
RUN docker-php-ext-install mysqli
COPY . /var/www/html
USER www-data