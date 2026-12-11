-- ShopSphere Database Schema & Seed Data
-- Compatible with MySQL 8 and Hibernate entities (CATEGORY, CUSTOMER, PRODUCT, CART, CART_PRODUCT)

SET SQL_MODE = 'IGNORE_SPACE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE DATABASE IF NOT EXISTS ecommjava;
USE ecommjava;

-- 1. Categories
CREATE TABLE IF NOT EXISTS CATEGORY (
    category_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(255) NULL
);

INSERT IGNORE INTO CATEGORY (category_id, name) VALUES
    (1, 'Fruits'),
    (2, 'Vegetables'),
    (3, 'Meat'),
    (4, 'Fish'),
    (5, 'Dairy'),
    (6, 'Bakery'),
    (7, 'Drinks'),
    (8, 'Sweets'),
    (9, 'Other');

-- 2. Customers / Users (mapped by User.java -> @Table(name="CUSTOMER"))
CREATE TABLE IF NOT EXISTS CUSTOMER (
    id       INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    address  VARCHAR(255) NULL,
    email    VARCHAR(255) NULL,
    password VARCHAR(255) NULL,
    role     VARCHAR(255) NULL,
    username VARCHAR(255) NULL,
    UNIQUE KEY UK_customer_username (username)
);

-- Default password for both accounts is "123456" (BCrypt)
INSERT IGNORE INTO CUSTOMER (address, email, password, role, username) VALUES
    ('123 Admin HQ', 'admin@shopsphere.com', '$2a$10$6GPL5hdZSOpp9dR1HIwm7O37RlcYr653gik.9EaDkSPF4sNqc/Czu', 'ROLE_ADMIN', 'admin'),
    ('765, 5th Avenue', 'lisa@gmail.com', '$2a$10$6GPL5hdZSOpp9dR1HIwm7O37RlcYr653gik.9EaDkSPF4sNqc/Czu', 'ROLE_NORMAL', 'lisa');

-- 3. Products (mapped by Product.java -> @Entity(name="PRODUCT"))
CREATE TABLE IF NOT EXISTS PRODUCT (
    product_id  INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(255) NULL,
    image       VARCHAR(255) NULL,
    name        VARCHAR(255) NULL,
    price       INT NOT NULL DEFAULT 0,
    quantity    INT NOT NULL DEFAULT 0,
    weight      INT NOT NULL DEFAULT 0,
    category_id INT NULL,
    customer_id INT NULL,
    CONSTRAINT FK_product_category FOREIGN KEY (category_id) REFERENCES CATEGORY (category_id) ON DELETE SET NULL,
    CONSTRAINT FK_product_customer FOREIGN KEY (customer_id) REFERENCES CUSTOMER (id) ON DELETE SET NULL
);

INSERT IGNORE INTO PRODUCT (product_id, description, image, name, price, quantity, weight, category_id) VALUES
    (1, 'Fresh and juicy organic red apples', 'https://freepngimg.com/save/9557-apple-fruit-transparent/744x744', 'Fresh Apples', 3, 40, 500, 1),
    (2, 'Farm-fresh free-range eggs (pack of 12)', 'https://www.nicepng.com/png/full/813-8132637_poiata-bunicii-cracked-egg.png', 'Farm Eggs', 4, 90, 600, 9),
    (3, 'Crisp organic garden carrots', 'https://freepngimg.com/thumb/carrot/1-carrot-png-image.png', 'Organic Carrots', 2, 55, 500, 2),
    (4, 'Artisan sourdough loaf baked daily', 'https://freepngimg.com/thumb/bread/1-bread-png-image.png', 'Sourdough Bread', 5, 25, 450, 6),
    (5, 'Pure cold-pressed orange juice', 'https://freepngimg.com/thumb/orange_juice/3-2-orange-juice-png-hd.png', 'Orange Juice', 4, 30, 1000, 7);

-- 4. Shopping Carts (mapped by Cart.java -> @Entity(name="CART"))
CREATE TABLE IF NOT EXISTS CART (
    id          INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NULL,
    CONSTRAINT FK_cart_customer FOREIGN KEY (customer_id) REFERENCES CUSTOMER (id) ON DELETE CASCADE
);

-- 5. Cart Line Items (mapped by CartProduct.java -> @Entity(name="CART_PRODUCT"))
CREATE TABLE IF NOT EXISTS CART_PRODUCT (
    id         INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    cart_id    INT NULL,
    product_id INT NULL,
    quantity   INT NOT NULL DEFAULT 1,
    CONSTRAINT FK_cart_product_cart FOREIGN KEY (cart_id) REFERENCES CART (id) ON DELETE CASCADE,
    CONSTRAINT FK_cart_product_product FOREIGN KEY (product_id) REFERENCES PRODUCT (product_id) ON DELETE CASCADE
);
