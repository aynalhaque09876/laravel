# Installation Guide

## Prerequisites

- PHP >= 8.1
- Composer
- MySQL >= 5.7 or MariaDB >= 10.3
- Node.js & NPM (for frontend assets)

## Step-by-Step Installation

### 1. Install Dependencies

```bash
composer install
```

### 2. Environment Configuration

Copy the `.env.example` file to `.env`:

```bash
cp .env.example .env
```

Edit `.env` file and configure:

- Database connection
- Application URL
- Mail settings
- Payment gateway credentials (bKash, Nagad, Rocket, SSLCommerz, Aamarpay, ShurjoPay)
- Courier service credentials (Pathao, RedX, SteadFast, Paperfly)
- Facebook Pixel & Conversion API
- Google Analytics & Tag Manager

### 3. Generate Application Key

```bash
php artisan key:generate
```

### 4. Database Setup

Create your database, then run migrations:

```bash
php artisan migrate
```

### 5. Create Storage Link

```bash
php artisan storage:link
```

### 6. Set Permissions

```bash
chmod -R 775 storage bootstrap/cache
```

### 7. Create Admin User

You can create an admin user manually in the database or use a seeder:

```bash
php artisan tinker
```

Then run:
```php
$user = \App\Models\User::create([
    'name' => 'Admin',
    'email' => 'admin@example.com',
    'password' => bcrypt('password'),
    'user_type' => 'admin',
    'is_active' => true,
]);
```

### 8. Queue Configuration (Optional)

If you want to use queues for background jobs:

```bash
php artisan queue:table
php artisan migrate
```

Start queue worker:
```bash
php artisan queue:work
```

### 9. Run Development Server

```bash
php artisan serve
```

Visit `http://localhost:8000` in your browser.

## Configuration Details

### Payment Gateways

Configure each payment gateway in `.env`:

- **bKash**: `BKASH_APP_KEY`, `BKASH_APP_SECRET`, `BKASH_USERNAME`, `BKASH_PASSWORD`
- **Nagad**: `NAGAD_MERCHANT_ID`, `NAGAD_MERCHANT_PRIVATE_KEY`
- **Rocket**: `ROCKET_API_KEY`, `ROCKET_SECRET_KEY`
- **SSLCommerz**: `SSLCOMMERZ_STORE_ID`, `SSLCOMMERZ_STORE_PASSWORD`
- **Aamarpay**: `AAMARPAY_STORE_ID`, `AAMARPAY_SIGNATURE_KEY`
- **ShurjoPay**: `SHURJOPAY_MERCHANT_ID`, `SHURJOPAY_MERCHANT_PASSWORD`

### Courier Services

Configure each courier service in `.env`:

- **Pathao**: `PATHAO_API_KEY`, `PATHAO_SECRET_KEY`, `PATHAO_USERNAME`, `PATHAO_PASSWORD`, `PATHAO_STORE_ID`
- **RedX**: `REDX_API_KEY`, `REDX_SECRET_KEY`
- **SteadFast**: `STEADFAST_API_KEY`, `STEADFAST_SECRET_KEY`
- **Paperfly**: `PAPERFLY_API_KEY`, `PAPERFLY_SECRET_KEY`

### Tracking & Analytics

- **Facebook**: `FACEBOOK_PIXEL_ID`, `FACEBOOK_ACCESS_TOKEN`, `FACEBOOK_CONVERSION_API_TOKEN`
- **Google**: `GOOGLE_ANALYTICS_ID`, `GOOGLE_TAG_MANAGER_ID`, `GOOGLE_API_SECRET`

## Production Deployment

1. Set `APP_ENV=production` and `APP_DEBUG=false` in `.env`
2. Optimize autoloader: `composer install --optimize-autoloader --no-dev`
3. Cache configuration: `php artisan config:cache`
4. Cache routes: `php artisan route:cache`
5. Cache views: `php artisan view:cache`
6. Set up queue workers and cron jobs
7. Configure web server (Nginx/Apache)
8. Set up SSL certificate
9. Configure backup system

## Cron Jobs

Add to your crontab:

```bash
* * * * * cd /path-to-your-project && php artisan schedule:run >> /dev/null 2>&1
```

## Troubleshooting

### Permission Issues

```bash
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache
```

### Clear Cache

```bash
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

### Database Issues

```bash
php artisan migrate:fresh  # WARNING: This will drop all tables
php artisan migrate:refresh
```

## Support

For issues and questions, please refer to the documentation or contact support.

