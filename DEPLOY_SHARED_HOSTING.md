# 🚀 Shared Hosting Deployment (cPanel/হোস্টিং)

## 📁 Folder Structure Setup

Shared hosting এ Laravel deploy করতে হলে structure এমন হতে হবে:

```
/home/username/
├── public_html/          (এইখানে public folder এর contents)
│   ├── index.php
│   ├── .htaccess
│   ├── css/
│   ├── js/
│   └── images/
│
└── laravel/              (Project root, public_html এর বাইরে)
    ├── app/
    ├── bootstrap/
    ├── config/
    ├── database/
    ├── routes/
    ├── storage/
    ├── vendor/
    ├── .env
    └── composer.json
```

## 🔧 Step-by-Step Setup

### Step 1: Files Upload

1. **cPanel File Manager** খুলুন
2. `laravel` নামে একটা folder তৈরি করুন (public_html এর বাইরে)
3. সব Laravel files `laravel/` folder এ upload করুন
4. `public_html` folder খালি করুন (যদি কিছু থাকে)

### Step 2: public/index.php Edit

`laravel/public/index.php` file edit করুন:

```php
<?php

use Illuminate\Http\Request;

define('LARAVEL_START', microtime(true));

// Path change করুন
require __DIR__.'/../../laravel/vendor/autoload.php';

$app = require_once __DIR__.'/../../laravel/bootstrap/app.php';

$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);

$response = $kernel->handle(
    $request = Request::capture()
)->send();

$kernel->terminate($request, $response);
```

### Step 3: public_html Setup

1. `laravel/public/` folder এর সব files copy করুন `public_html/` এ
2. `public_html/index.php` edit করুন (উপরের code দিয়ে)

### Step 4: .htaccess File

`public_html/.htaccess`:

```apache
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes If Not A Folder...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
```

### Step 5: .env File Setup

`laravel/.env` file edit করুন:

```env
APP_NAME="Multi-Vendor E-commerce"
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=cpanel_db_name
DB_USERNAME=cpanel_db_user
DB_PASSWORD=cpanel_db_password

# Mail (cPanel mail settings)
MAIL_MAILER=smtp
MAIL_HOST=mail.yourdomain.com
MAIL_PORT=587
MAIL_USERNAME=noreply@yourdomain.com
MAIL_PASSWORD=your_email_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@yourdomain.com
MAIL_FROM_NAME="${APP_NAME}"
```

### Step 6: Composer Install (SSH দিয়ে)

যদি SSH access থাকে:

```bash
cd ~/laravel
composer install --optimize-autoloader --no-dev
php artisan key:generate
php artisan migrate
php artisan storage:link
```

**যদি SSH না থাকে**, তাহলে:
- Local এ `composer install` করুন
- `vendor/` folder upload করুন
- `php artisan key:generate` local এ run করে key copy করুন

### Step 7: Storage Link

SSH দিয়ে:
```bash
cd ~/laravel
php artisan storage:link
```

**অথবা manually:**
`public_html/storage` → `laravel/storage/app/public` এ symlink করুন

### Step 8: Permissions

cPanel File Manager এ:
- `laravel/storage/` → 755
- `laravel/bootstrap/cache/` → 755

### Step 9: Database Setup

1. cPanel → MySQL Databases
2. Database create করুন
3. User create করুন
4. User কে database এর সাথে link করুন
5. `.env` file এ credentials দিন

### Step 10: Test

1. Browser এ `https://yourdomain.com` visit করুন
2. যদি error দেখায়, `laravel/storage/logs/laravel.log` check করুন

---

## 🔄 Alternative Method (Subdomain)

যদি subdomain use করতে চান:

1. cPanel → Subdomains
2. `app.yourdomain.com` create করুন
3. Document root: `/home/username/laravel/public`
4. সব files `laravel/` folder এ রাখুন
5. `public/` folder এর contents move করার দরকার নেই

---

## ⚠️ Important Notes

1. **.env file** কখনো public_html এ রাখবেন না
2. **vendor/** folder upload করতে হবে
3. **storage/** folder permissions ঠিক রাখুন
4. **APP_DEBUG=false** production এ রাখুন
5. **APP_URL** সঠিক domain দিন

---

## 🐛 Troubleshooting

### 500 Error
- Logs check: `laravel/storage/logs/laravel.log`
- Permissions check করুন
- .htaccess file check করুন

### Database Error
- cPanel MySQL credentials check করুন
- .env file এ DB credentials verify করুন

### File Not Found
- Paths check করুন
- index.php file এ paths ঠিক আছে কিনা দেখুন

