# 🛒 Multi-Vendor E-commerce Platform

## 📦 Installation (ইনস্টলেশন)

### 1. Dependencies Install করুন

```bash
composer install
```

### 2. .env File Setup

`.env` file edit করুন এবং database credentials দিন:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=your_database
DB_USERNAME=your_username
DB_PASSWORD=your_password
```

### 3. Application Key Generate করুন

```bash
php artisan key:generate
```

### 4. Database Migrate করুন

```bash
php artisan migrate
```

### 5. Storage Link Create করুন

```bash
php artisan storage:link
```

### 6. Server Run করুন

```bash
php artisan serve
```

Browser এ visit করুন: `http://localhost:8000`

---

## 🚀 Live Hosting

বিস্তারিত guide দেখুন:
- **HOSTING_GUIDE_BN.md** - সম্পূর্ণ hosting guide (বাংলা)
- **DEPLOY_SHARED_HOSTING.md** - Shared hosting এর জন্য
- **QUICK_DEPLOY.md** - Quick deployment steps

---

## ⚙️ Configuration

### Payment Gateways
`.env` file এ payment gateway credentials দিন:
- bKash
- Nagad
- Rocket
- SSLCommerz
- Aamarpay
- ShurjoPay

### Courier Services
- Pathao
- RedX
- SteadFast
- Paperfly

### Analytics
- Facebook Pixel
- Google Analytics

---

## 👤 Admin User Create

```bash
php artisan tinker
```

```php
\App\Models\User::create([
    'name' => 'Admin',
    'email' => 'admin@example.com',
    'password' => bcrypt('password'),
    'user_type' => 'admin',
    'is_active' => true,
]);
```

---

## 📝 Important Commands

```bash
# Cache clear
php artisan cache:clear
php artisan config:clear
php artisan route:clear

# Production optimization
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

## 🆘 Help

যদি কোনো সমস্যা হয়:
1. `storage/logs/laravel.log` check করুন
2. `.env` file verify করুন
3. File permissions check করুন

