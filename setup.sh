#!/bin/bash

# Laravel Setup Script for Production

echo "🚀 Starting Laravel Setup..."

# Generate Application Key
php artisan key:generate

# Run Migrations
echo "📦 Running migrations..."
php artisan migrate --force

# Create Storage Link
echo "🔗 Creating storage link..."
php artisan storage:link

# Cache Configuration
echo "⚡ Caching configuration..."
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Set Permissions
echo "🔐 Setting permissions..."
chmod -R 775 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache

echo "✅ Setup Complete!"
echo ""
echo "Next steps:"
echo "1. Create admin user"
echo "2. Configure payment gateways in .env"
echo "3. Configure courier services in .env"
echo "4. Test the application"

