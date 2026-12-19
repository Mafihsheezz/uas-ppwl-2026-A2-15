# 1) Image dasar: PHP 8.4 + web server FrankenPHP
FROM dunglas/frankenphp:1-php8.4-bookworm AS base
RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" \
    && install-php-extensions intl zip gd pdo_pgsql pdo_mysql
WORKDIR /app

# 2) Install dependency Composer (tanpa paket dev)
FROM base AS dependencies
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-interaction --no-progress \
    --no-scripts --optimize-autoloader --prefer-dist
COPY . .
RUN mkdir -p storage/framework/cache storage/framework/sessions \
        storage/framework/views bootstrap/cache storage/app/private \
    && composer dump-autoload --no-dev --classmap-authoritative \
    && ln -sfn /app/storage/app/public /app/public/storage

# 3) Image akhir yang dijalankan Vercel
FROM base AS runtime
COPY --from=dependencies --chown=www-data:www-data /app /app
COPY --chown=www-data:www-data Caddyfile /etc/frankenphp/Caddyfile
RUN setcap CAP_NET_BIND_SERVICE=+eip /usr/local/bin/frankenphp \
    && chown -R www-data:www-data /config/caddy /data/caddy
ENV PORT=80 APP_ENV=production APP_DEBUG=false LOG_CHANNEL=stderr
USER www-data
CMD ["frankenphp", "run", "--config", "/etc/frankenphp/Caddyfile"]
