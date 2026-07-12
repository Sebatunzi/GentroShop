# GentroShop

A multi-role e-commerce web app (Admin / Seller / Customer) built with **PHP + PDO/MySQL**, no framework. Sellers list products, customers browse and check out, admins moderate products and users.

## Screenshots

<img width="1902" height="945" alt="homephp" src="https://github.com/user-attachments/assets/d366546a-04fe-4532-8311-9f8a99aac6b8" />
<img width="1901" height="970" alt="producs" src="https://github.com/user-attachments/assets/05f925f0-317c-4c2f-98b9-63ed1d5cb690" />
<img width="1905" height="970" alt="cart" src="https://github.com/user-attachments/assets/73091660-3f1d-4a80-bd83-8ffa7b4338c6" />
<img width="1902" height="970" alt="cart2" src="https://github.com/user-attachments/assets/80916182-273f-4834-a79d-120bc2acff08" />
<img width="1897" height="970" alt="login" src="https://github.com/user-attachments/assets/72f8f2e0-f91c-4138-9956-93fc1d76395f" />

## Requirements

- PHP 8.1+ with the **PDO MySQL** extension enabled
- MySQL 8+ or MariaDB 10.4+
- A local web server: PHP's built-in server, or Apache/Nginx (e.g. via XAMPP/WAMP/MAMP/Laragon)

## Project structure

```
├── about.php               About page
├── Community.php           Community page
├── Support.php              Support / FAQ page
├── index.php                Home page (featured & trending products)
├── login.php / register.php Auth pages
├── logout.php
├── products.php              Product listing + category filter
├── product-detail.php        Single product page + comments
├── cart.php / checkout.php   Cart & order placement
├── admin/                    Admin dashboard, manage products/users
├── seller/                   Seller dashboard, upload/manage products
├── customer/                 Customer profile & order history
├── includes/                 functions.php, navbar.php, session.php
├── config/db.php             Database connection settings
├── db/gentroshop.sql         Full database schema + seed data
├── assets/style.css          Site styling
└── uploads/products/         Product images (uploaded via seller panel)
```

## Setup — running from scratch

### 1. Get the code
Unzip the project into your web server's document root (e.g. `htdocs/`, `www/`, or any folder you'll serve with `php -S`).

### 2. Create the database
Import the schema, which also creates the `gentroshop` database and seeds it with categories, demo users, and one sample product:

```bash
mysql -u root -p < db/gentroshop.sql
```

If you're using phpMyAdmin instead: create nothing manually — just open the **Import** tab, select `db/gentroshop.sql`, and run it (the file contains `CREATE DATABASE IF NOT EXISTS gentroshop`).

### 3. Configure the database connection
Open `config/db.php` and adjust credentials if needed (defaults match a typical local MySQL install):

```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'gentroshop');
```

### 4. Set upload folder permissions
Product images/documents are saved to `uploads/products/`. Make sure this folder (already included) is writable by the web server:

```bash
chmod -R 775 uploads/
```

### 5. Run the app

**Option A — PHP built-in server (quickest, no Apache/Nginx needed):**
```bash
php -S localhost:8000
```
Then visit `http://localhost:8000`.

**Option B — XAMPP / WAMP / MAMP / Laragon:**
Place the project folder inside `htdocs/` (or the equivalent), start Apache + MySQL from the control panel, then visit `http://localhost/GentroShop`.

### 6. Log in
Use the **Quick demo logins** on the login page, or these accounts directly:

| Role     | Email                        | Password    |
|----------|-------------------------------|-------------|
| Admin    | admin@accesstech.com          | admin123    |
| Seller   | seller@accesstech.com         | seller123   |
| Customer | customer@accesstech.com       | customer123 |

Or register a new Customer/Seller account from `register.php`.

## Notes

- Prices are handled as plain `DECIMAL(12,2)` (displayed with a `$` prefix in `formatPrice()` in `includes/functions.php`) — adjust currency formatting there if you need RWF or another currency.
- The Admin dashboard can approve/hide products, feature products on the homepage, and ban users.
- The Support and Community pages' contact/newsletter forms are currently front-end only (no backend table) — wire them up if you need persistence.

