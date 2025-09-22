USE ecommerce_db;

-- 1️⃣ Insert Users
INSERT INTO users (first_name, last_name, email, password_hash, phone)
VALUES 
('John', 'Doe', 'john@example.com', 'hashedpassword1', '1234567890'),
('Jane', 'Smith', 'jane@example.com', 'hashedpassword2', '0987654321');

-- 2️⃣ Insert Categories
INSERT INTO categories (name, parent_id, description)
VALUES
('Electronics', NULL, 'All electronic items'),
('Mobiles', 1, 'Smartphones and accessories'),
('Laptops', 1, 'All types of laptops');

-- 3️⃣ Insert Products
INSERT INTO products (sku, name, description, price, category_id, stock_quantity)
VALUES
('SKU001', 'iPhone 15', 'Latest Apple iPhone', 1200.00, 2, 50),
('SKU002', 'Dell XPS 13', 'Powerful laptop', 1000.00, 3, 30);

-- 4️⃣ Insert Product Images
INSERT INTO product_images (product_id, url, alt_text, is_primary)
VALUES
(1, 'https://example.com/iphone15.jpg', 'iPhone 15 Image', 1),
(2, 'https://example.com/dellxps13.jpg', 'Dell XPS 13 Image', 1);

-- 5️⃣ Insert Addresses
INSERT INTO addresses (user_id, line1, line2, city, state, country, postal_code, is_default_shipping, is_default_billing)
VALUES
(1, '123 Main St', 'Apt 4B', 'New York', 'NY', 'USA', '10001', 1, 1),
(2, '456 Elm St', '', 'Los Angeles', 'CA', 'USA', '90001', 1, 1);

-- 6️⃣ Insert Orders
INSERT INTO orders (user_id, order_status, total_amount, shipping_address_id, billing_address_id)
VALUES
(1, 'pending', 1200.00, 1, 1),
(2, 'pending', 1000.00, 2, 2);

-- 7️⃣ Insert Order Items
INSERT INTO order_items (order_id, product_id, unit_price, quantity, subtotal)
VALUES
(1, 1, 1200.00, 1, 1200.00),
(2, 2, 1000.00, 1, 1000.00);

-- 8️⃣ Insert Cart
INSERT INTO cart (user_id)
VALUES
(1),
(2);

-- 9️⃣ Insert Cart Items
INSERT INTO cart_items (cart_id, product_id, quantity)
VALUES
(1, 2, 1),
(2, 1, 1);

-- 🔟 Insert Payments
INSERT INTO payments (user_id, order_id, amount, payment_method, status, transaction_id)
VALUES
(1, 1, 1200.00, 'card', 'success', 'TXN001'),
(2, 2, 1000.00, 'upi', 'success', 'TXN002');

-- 1️⃣1️⃣ Insert Reviews
INSERT INTO reviews (product_id, user_id, rating, comment)
VALUES
(1, 1, 5, 'Excellent phone!'),
(2, 2, 4, 'Good laptop, but battery life could improve');
