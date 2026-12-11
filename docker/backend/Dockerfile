# Dev image for the Laravel backend.
# PHP 8.4 matches Debian 13 on the prod VPS.
FROM php:8.4-cli

# Tools Composer needs to fetch packages.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip \
    && rm -rf /var/lib/apt/lists/*

# PHP extensions for MariaDB, Laravel and Composer.
COPY --from=mlocati/php-extension-installer:2 /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions pdo_mysql intl zip

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

# Writable Composer cache for the non-root user.
ENV COMPOSER_HOME=/tmp/composer

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /app
EXPOSE 8000

ENTRYPOINT ["entrypoint.sh"]
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
