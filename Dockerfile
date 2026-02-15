FROM php:7.4-apache

RUN docker-php-ext-install pdo_mysql mysqli

COPY . /var/www/html/

RUN chown -R www-data:www-data /var/www/html

RUN a2enmod rewrite

EXPOSE 80