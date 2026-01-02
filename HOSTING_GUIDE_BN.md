# 🚀 Live Hosting Guide (বাংলা)

## 📋 প্রস্তুতি (Preparation)

### 1. Requirements চেক করুন
- PHP >= 8.1
- MySQL >= 5.7
- Composer installed
- SSH access (VPS/Cloud এর জন্য)

---

## 🌐 Shared Hosting এ Deploy (cPanel/হোস্টিং প্যানেল)

### Step 1: Files Upload করুন

1. **FileZilla বা cPanel File Manager** দিয়ে সব files upload করুন
2. **public** folder এর contents **public_html** এ move করুন
3. Project এর বাকি files **public_html** এর বাইরে রাখুন

```
public_html/
├── index.php
├── .htaccess
└── assets/

laravel_project/
├── app/
├── config/
├── database/
├── routes/
└── ...
```

### Step 2: .env File Setup

1. cPanel File Manager এ `.env` file খুলুন
2. Database credentials দিন:

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_db_username
DB_PASSWORD=your_db_password
```

3. Application key generate করুন:
```bash
php artisan key:generate
```

### Step 3: Database Setup

1. cPanel → MySQL Databases
2. Database create করুন
3. User create করুন এবং database এর সাথে link করুন
4. cPanel → phpMyAdmin
5. Import করুন (যদি SQL file থাকে)

**অথবা SSH দিয়ে:**
```bash
php artisan migrate
```

### Step 4: File Permissions

cPanel File Manager এ:
- `storage/` folder → 755 permission
- `bootstrap/cache/` folder → 755 permission

### Step 5: .htaccess Setup

`public_html/.htaccess` file এ:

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

### Step 6: public/index.php Edit করুন

`public/index.php` file এ path ঠিক করুন:

```php
require __DIR__.'/../../vendor/autoload.php';
$app = require_once __DIR__.'/../../bootstrap/app.php';
```

---

## 🖥️ VPS/Cloud Server (DigitalOcean, AWS, Vultr)

### Step 1: Server Setup

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install PHP 8.1
sudo apt install php8.1 php8.1-fpm php8.1-mysql php8.1-xml php8.1-mbstring php8.1-curl php8.1-zip -y

# Install Composer
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

# Install MySQL
sudo apt install mysql-server -y

# Install Nginx
sudo apt install nginx -y
```

### Step 2: Project Upload

```bash
# Clone বা upload করুন
cd /var/www
sudo git clone your-repo-url ecommerce
# অথবা
sudo scp -r /local/path/* user@server:/var/www/ecommerce
```

### Step 3: Composer Install

```bash
cd /var/www/ecommerce
composer install --optimize-autoloader --no-dev
```

### Step 4: .env Setup

```bash
cp .env.example .env
nano .env
```

`.env` file এ:

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_DATABASE=ecommerce_db
DB_USERNAME=ecommerce_user
DB_PASSWORD=strong_password_here
```

### Step 5: Generate Key & Setup

```bash
php artisan key:generate
php artisan migrate
php artisan storage:link
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### Step 6: Permissions

```bash
sudo chown -R www-data:www-data /var/www/ecommerce
sudo chmod -R 755 /var/www/ecommerce
sudo chmod -R 775 /var/www/ecommerce/storage
sudo chmod -R 775 /var/www/ecommerce/bootstrap/cache
```

### Step 7: Nginx Configuration

`/etc/nginx/sites-available/ecommerce`:

```nginx
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;
    root /var/www/ecommerce/public;

    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-Content-Type-Options "nosniff";

    index index.php;

    charset utf-8;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location = /favicon.ico { access_log off; log_not_found off; }
    location = /robots.txt  { access_log off; log_not_found off; }

    error_page 404 /index.php;

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.(?!well-known).* {
        deny all;
    }
}
```

Enable করুন:

```bash
sudo ln -s /etc/nginx/sites-available/ecommerce /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

### Step 8: SSL Certificate (Let's Encrypt)

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

### Step 9: Queue Worker Setup

`/etc/supervisor/conf.d/ecommerce-worker.conf`:

```ini
[program:ecommerce-worker]
process_name=%(program_name)s_%(process_num)02d
command=php /var/www/ecommerce/artisan queue:work --sleep=3 --tries=3
autostart=true
autorestart=true
stopasgroup=true
killasgroup=true
user=www-data
numprocs=2
redirect_stderr=true
stdout_logfile=/var/www/ecommerce/storage/logs/worker.log
stopwaitsecs=3600
```

```bash
sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl start ecommerce-worker:*
```

### Step 10: Cron Job Setup

```bash
sudo crontab -e -u www-data
```

Add করুন:

```cron
* * * * * cd /var/www/ecommerce && php artisan schedule:run >> /dev/null 2>&1
```

---

## 🔧 Important Settings

### Production .env Settings

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

# Security
SESSION_SECURE_COOKIE=true

# Database
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_DATABASE=your_db
DB_USERNAME=your_user
DB_PASSWORD=strong_password

# Mail (Gmail example)
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=your-email@gmail.com
MAIL_FROM_NAME="${APP_NAME}"
```

### Cache Commands (Production)

```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

### Clear Cache (যদি সমস্যা হয়)

```bash
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

---

## ✅ Checklist

- [ ] .env file properly configured
- [ ] Database created and migrated
- [ ] Storage link created
- [ ] File permissions set correctly
- [ ] Application key generated
- [ ] Nginx/Apache configured
- [ ] SSL certificate installed
- [ ] Queue worker running
- [ ] Cron job setup
- [ ] Admin user created
- [ ] Test payment gateway
- [ ] Test email sending

---

## 🆘 Common Issues & Solutions

### Issue 1: 500 Error
```bash
# Check logs
tail -f storage/logs/laravel.log

# Fix permissions
sudo chmod -R 775 storage bootstrap/cache
```

### Issue 2: Database Connection Error
- Check .env DB credentials
- Check MySQL service: `sudo systemctl status mysql`
- Check firewall rules

### Issue 3: Permission Denied
```bash
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache
```

### Issue 4: Route Not Found
```bash
php artisan route:clear
php artisan route:cache
```

---

## 📞 Support

যদি কোনো সমস্যা হয়, logs check করুন:
```bash
tail -f storage/logs/laravel.log
```

