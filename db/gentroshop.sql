-- =========================================================
-- gentroshop DATABASE SCHEMA
-- CAT 2 Project — e-shopping website (GentroShop)
-- Roles: Admin, Seller, Customer (all stored in `users`)
-- Rebuilt to match the actual columns/queries used by the PHP code.
-- =========================================================

CREATE DATABASE IF NOT EXISTS gentroshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gentroshop;

-- ---------------------------------------------------------
-- 1. USERS  (Admin / Seller / Customer all live here)
-- ---------------------------------------------------------
CREATE TABLE users (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100)        NOT NULL,
    email         VARCHAR(150)        NOT NULL UNIQUE,
    password      VARCHAR(255)        NOT NULL,           -- hashed with password_hash()
    role          ENUM('admin','seller','customer') NOT NULL DEFAULT 'customer',
    location      VARCHAR(255)        NULL,
    avatar        VARCHAR(255)        NULL,
    status        ENUM('active','banned') NOT NULL DEFAULT 'active',
    created_at    TIMESTAMP           DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 2. CATEGORIES  (used by products.php / index.php filters)
-- ---------------------------------------------------------
CREATE TABLE categories (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 3. PRODUCTS  (entered by Seller, moderated by Admin)
-- ---------------------------------------------------------
CREATE TABLE products (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    seller_id     INT NOT NULL,
    category_id   INT NOT NULL,
    name          VARCHAR(150) NOT NULL,
    description   TEXT NULL,
    price         DECIMAL(12,2) NOT NULL,
    stock         INT NOT NULL DEFAULT 0,
    image         VARCHAR(255) NULL,
    document      VARCHAR(255) NULL,        -- optional manual/spec sheet upload
    location      VARCHAR(255) NULL,
    status        ENUM('active','inactive','deleted') NOT NULL DEFAULT 'active',
    featured      TINYINT(1) NOT NULL DEFAULT 0,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (seller_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 4. ORDERS  (placed by Customer at checkout)
-- ---------------------------------------------------------
CREATE TABLE orders (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    customer_id       INT NOT NULL,
    total             DECIMAL(12,2) NOT NULL,
    shipping_name     VARCHAR(150) NULL,
    shipping_address  VARCHAR(255) NULL,
    shipping_city     VARCHAR(100) NULL,
    payment_method    VARCHAR(50)  NULL,
    status            ENUM('pending','processing','completed','cancelled') NOT NULL DEFAULT 'pending',
    created_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    qty           INT NOT NULL DEFAULT 1,
    price         DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 5. COMMENTS  (Customer reviewing a product)
-- ---------------------------------------------------------
CREATE TABLE comments (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    product_id    INT NOT NULL,
    user_id       INT NOT NULL,
    text          TEXT NOT NULL,
    rating        TINYINT NOT NULL DEFAULT 5,   -- 1 to 5
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================================
-- SEED DATA
-- Matches the "Quick demo logins" buttons on login.php
-- (admin@accesstech.com / seller@accesstech.com / customer@accesstech.com)
-- Passwords below are password_hash() BCRYPT hashes for: admin123 / seller123 / customer123
-- =========================================================
INSERT INTO users (name, email, password, role, location) VALUES
('Site Administrator', 'admin@accesstech.com',    '$2b$10$hkxluAYeu/NbD4qLmooT7eEniArtk32jy4VdBZGJ0vw.EzMcclCqq', 'admin',    'Kigali, Rwanda'),
('Demo Seller',        'seller@accesstech.com',   '$2b$10$2zJOctIGWKdtA0YXw6OdgOnMvStPJw9Rliys0FyjKwHinWhTgE6aK', 'seller',   'Musanze, Rwanda'),
('Demo Customer',      'customer@accesstech.com', '$2b$10$nxei7MTUKZXOlZbaN4T90eGocdooZYYTj.KCMD2jhck6Uqj6l93tm', 'customer', 'Kigali, Rwanda');

INSERT INTO categories (name) VALUES
('Electronics'), ('Fashion'), ('Home & Living'), ('Beauty & Health'), ('Sports & Outdoors');

-- Sample product from the demo seller so the storefront isn't empty
INSERT INTO products (seller_id, category_id, name, description, price, stock, image, status, featured)
VALUES (
  (SELECT id FROM users WHERE email = 'seller@accesstech.com'),
  (SELECT id FROM categories WHERE name = 'Electronics'),
  'Wireless Bluetooth Headphones',
  'Over-ear wireless headphones with noise cancellation and 20-hour battery life.',
  45000.00,
  25,
  NULL,
  'active',
  1
);
