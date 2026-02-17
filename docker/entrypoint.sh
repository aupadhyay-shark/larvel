#!/bin/sh
set -e

# Cache Laravel configuration and routes for performance
php artisan config:cache || true
php artisan route:cache || true
php artisan view:cache || true

exec "$@"
