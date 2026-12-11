#!/bin/sh
# Prépare le backend au démarrage du conteneur, puis lance la commande demandée.
set -e

cd /app

# Dépendances PHP : installées au premier lancement ou quand composer.lock change
if [ ! -f vendor/autoload.php ] || [ composer.lock -nt vendor/autoload.php ]; then
    composer install --no-interaction --prefer-dist
fi

# Fichier d'environnement et clé de l'application
if [ ! -f .env ]; then
    cp .env.example .env
fi
if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --no-interaction
fi

# Schéma de la base (MariaDB est déjà prête : voir depends_on dans compose.yaml)
php artisan migrate --force --no-interaction

exec "$@"
