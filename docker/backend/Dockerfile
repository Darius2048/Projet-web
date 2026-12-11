# Image de développement du backend Laravel.
# PHP 8.4 : la version fournie par Debian 13, comme sur le VPS de prod.
FROM php:8.4-cli

# Outils requis par Composer (téléchargement et décompression des paquets)
RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip \
    && rm -rf /var/lib/apt/lists/*

# Extensions PHP : pdo_mysql pour MariaDB, intl et zip pour Laravel et Composer
COPY --from=mlocati/php-extension-installer:2 /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions pdo_mysql intl zip

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

# Cache Composer accessible à l'utilisateur non root défini dans compose.yaml
ENV COMPOSER_HOME=/tmp/composer

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /app
EXPOSE 8000

ENTRYPOINT ["entrypoint.sh"]
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
