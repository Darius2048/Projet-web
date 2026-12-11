#!/bin/sh
# Prepare the backend, then run the given command.
set -e

cd /app

# Install PHP deps on first run or when composer.lock changes.
if [ ! -f vendor/autoload.php ] || [ composer.lock -nt vendor/autoload.php ]; then
    composer install --no-interaction --prefer-dist
fi

# Create .env and the app key if missing.
if [ ! -f .env ]; then
    cp .env.example .env
fi
if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --no-interaction
fi

# Run migrations. MariaDB is ready (see depends_on).
php artisan migrate --force --no-interaction

exec "$@"
