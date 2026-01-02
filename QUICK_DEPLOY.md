# ⚡ Quick Deployment Guide

## 🎯 Fastest Way to Deploy

### Option 1: Shared Hosting (cPanel) - Easiest

1. **Upload Files**
   - সব files upload করুন hosting এ
   - `public/` folder এর contents → `public_html/`
   - বাকি files → `laravel/` folder (public_html এর বাইরে)

2. **Edit public_html/index.php**
   ```php
   require __DIR__.'/../laravel/vendor/autoload.php';
   $app = require_once __DIR__.'/../laravel/bootstrap/app.php';
   ```

3. **Setup .env**
   - `laravel/.env` file edit করুন
   - Database credentials দিন
   - `APP_URL=https://yourdomain.com` set করুন

4. **Generate Key** (SSH দিয়ে):
   ```bash
   cd laravel
   php artisan key:generate
   php artisan migrate
   php artisan storage:link
   ```

5. **Done!** 🎉

---

### Option 2: VPS/Cloud Server

```bash
# 1. Clone project
git clone your-repo /var/www/ecommerce

# 2. Install dependencies
cd /var/www/ecommerce
composer install --no-dev --optimize-autoloader

# 3. Setup .env
cp .env.example .env
nano .env  # Edit with your settings

# 4. Generate key & setup
php artisan key:generate
php artisan migrate
php artisan storage:link

# 5. Set permissions
sudo chown -R www-data:www-data /var/www/ecommerce
sudo chmod -R 775 storage bootstrap/cache

# 6. Configure Nginx (see HOSTING_GUIDE_BN.md)
# 7. Setup SSL
sudo certbot --nginx -d yourdomain.com
```

---

## 📝 .env File Configuration

### Minimum Required Settings:

```env
APP_NAME="Multi-Vendor E-commerce"
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database
DB_USERNAME=your_username
DB_PASSWORD=your_password

# Generate this key
APP_KEY=base64:YOUR_GENERATED_KEY_HERE
```

### Generate APP_KEY:

```bash
php artisan key:generate
```

এই command automatically `.env` file এ key add করবে।

---

## 🔑 Important Commands

### First Time Setup:
```bash
php artisan key:generate      # Generate app key
php artisan migrate            # Create database tables
php artisan storage:link      # Link storage folder
php artisan db:seed           # Seed data (optional)
```

### Production Optimization:
```bash
php artisan config:cache      # Cache config
php artisan route:cache       # Cache routes
php artisan view:cache        # Cache views
php artisan optimize          # All optimizations
```

### Clear Cache (if issues):
```bash
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

---

## 🗄️ Database Setup

### cPanel MySQL:
1. cPanel → MySQL Databases
2. Create database: `ecommerce_db`
3. Create user: `ecommerce_user`
4. Add user to database
5. Copy credentials to `.env`

### Command Line (VPS):
```bash
mysql -u root -p
CREATE DATABASE ecommerce_db;
CREATE USER 'ecommerce_user'@'localhost' IDENTIFIED BY 'strong_password';
GRANT ALL PRIVILEGES ON ecommerce_db.* TO 'ecommerce_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

---

## 👤 Create Admin User

### Method 1: Tinker
```bash
php artisan tinker
```

Then:
```php
$user = \App\Models\User::create([
    'name' => 'Admin',
    'email' => 'admin@example.com',
    'password' => bcrypt('your_password'),
    'user_type' => 'admin',
    'is_active' => true,
]);
```

### Method 2: Seeder (Create seeder first)
```bash
php artisan make:seeder AdminUserSeeder
```

---

## ✅ Post-Deployment Checklist

- [ ] .env file configured
- [ ] APP_KEY generated
- [ ] Database created and migrated
- [ ] Storage link created
- [ ] File permissions set (775 for storage, cache)
- [ ] Admin user created
- [ ] Test homepage loads
- [ ] Test registration
- [ ] Test login
- [ ] SSL certificate installed (for production)
- [ ] Payment gateways configured
- [ ] Email settings configured

---

## 🆘 Common Issues

### "No application encryption key"
```bash
php artisan key:generate
```

### "SQLSTATE[HY000] [1045] Access denied"
- Check `.env` database credentials
- Verify database user has permissions

### "The stream or file could not be opened"
```bash
chmod -R 775 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

### "Route not found"
```bash
php artisan route:clear
php artisan route:cache
```

---

## 📞 Need Help?

1. Check logs: `storage/logs/laravel.log`
2. Enable debug temporarily: `APP_DEBUG=true` in `.env`
3. Check file permissions
4. Verify database connection

