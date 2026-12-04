# A stock Laravel app, tuned the way the docs recommend for
# production: opcache on, config/route/view cached, no dev
# dependencies. Out-of-the-box SQLite and database sessions.
FROM php:8.3-apache

RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip \
 && docker-php-ext-install opcache \
 && a2enmod rewrite \
 && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY opcache.ini /usr/local/etc/php/conf.d/zz-opcache.ini

RUN composer create-project laravel/laravel /var/www/app \
      --no-interaction --prefer-dist --no-dev \
 && cd /var/www/app && composer dump-autoload --optimize --no-dev

WORKDIR /var/www/app

COPY web.php routes/web.php
COPY show.blade.php resources/views/users/show.blade.php
COPY DatabaseSeeder.php database/seeders/DatabaseSeeder.php

RUN sed -i -e 's/^APP_ENV=.*/APP_ENV=production/' \
           -e 's/^APP_DEBUG=.*/APP_DEBUG=false/' .env \
 && php artisan migrate:fresh --seed --force \
 && php artisan config:cache \
 && php artisan route:cache \
 && php artisan view:cache \
 && chown -R www-data:www-data storage bootstrap/cache database

ENV APACHE_DOCUMENT_ROOT=/var/www/app/public
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
      /etc/apache2/sites-available/*.conf /etc/apache2/apache2.conf \
 && sed -ri -e 's!AllowOverride None!AllowOverride All!g' /etc/apache2/apache2.conf
