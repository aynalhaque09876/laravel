# Multi-Vendor E-commerce Platform

A complete, production-ready, Bangladesh-focused Multi-Vendor E-commerce platform built with Laravel 10/11 and Blade templates.

## Features

### Backend
- Complete database migrations for all entities
- Eloquent models with relationships
- Service layer for payments, couriers, tracking, fraud detection, and shipping
- Role-based access control
- Admin, Vendor, and Customer panels
- Queue and Cron job support

### Frontend
- Responsive Blade templates
- Product catalog with filtering
- Shopping cart and checkout
- Order tracking
- Reviews and ratings

### Multi-Vendor System
- Vendor registration and approval workflow
- Vendor dashboard with sales analytics
- Commission-based system
- Vendor wallet and payout management

### Payment Gateways (Bangladesh)
- Cash on Delivery (COD)
- bKash
- Nagad
- Rocket
- SSLCommerz
- Aamarpay
- ShurjoPay

### Courier Services (Bangladesh)
- Pathao API
- RedX API
- SteadFast API
- Paperfly API

### Tracking & Analytics
- Facebook Pixel integration
- Facebook Conversion API
- Google Analytics 4
- Google Tag Manager

### Security
- CSRF protection
- IP blocking system
- Fraud detection
- Role-based middleware

## Installation

1. Clone the repository
2. Install dependencies: `composer install`
3. Copy `.env.example` to `.env` and configure
4. Generate application key: `php artisan key:generate`
5. Run migrations: `php artisan migrate`
6. Seed database (optional): `php artisan db:seed`

## Configuration

Configure payment gateways, courier services, and tracking in `.env` file.

## License

MIT

