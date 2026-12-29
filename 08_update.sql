USE chotute_db;

INSERT IGNORE INTO users (full_name, email, phone, password, role)
VALUES ('Lê Văn C', 'levanc@gmail.com', '0933444555', '123456', 'customer');

INSERT INTO products (seller_id, name, price, quantity, story, donation_percent, status)
SELECT 2, 'Móc khóa len Cừu xinh xắn mẫu mới', 105000, 12, 'Chú cừu len trắng mềm mại góp quỹ thiện nguyện.', 15, 'pending'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM products WHERE seller_id = 2 AND name = 'Móc khóa len Cừu xinh xắn mẫu mới'
);

SET @new_product_id = (
    SELECT id FROM products WHERE seller_id = 2 AND name = 'Móc khóa len Cừu xinh xắn mẫu mới' LIMIT 1
);


INSERT INTO product_colors (product_id, color_name)
SELECT @new_product_id, 'Trắng kem'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM product_colors WHERE product_id = @new_product_id AND color_name = 'Trắng kem'
);


INSERT INTO product_images (product_id, image_url)
SELECT @new_product_id, 'moc-khoa-cuu-moi.jpg'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM product_images WHERE product_id = @new_product_id AND image_url = 'moc-khoa-cuu-moi.jpg'
);


INSERT INTO cart_items (user_id, product_id, color_id, quantity)
SELECT 4, @new_product_id, c.id, 1
FROM product_colors c
WHERE c.product_id = @new_product_id
  AND NOT EXISTS (
      SELECT 1 FROM cart_items ci
      WHERE ci.user_id = 4 AND ci.product_id = @new_product_id
  )
LIMIT 1;


INSERT INTO orders (customer_id, receiver_name, receiver_phone, shipping_address,
                    total_amount, expected_delivery_date, status)
SELECT 6, 'Hứa Hồng Nhung', '0944333222', 'Cần Thơ', 105000, '2026-12-28', 'pending'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM orders WHERE customer_id = 6 AND total_amount = 105000 AND expected_delivery_date = '2026-12-28'
);

SET @order_id = (
    SELECT id FROM orders
    WHERE customer_id = 6 AND total_amount = 105000 AND expected_delivery_date = '2026-12-28'
    LIMIT 1
);

INSERT INTO order_details (order_id, product_id, color_id, quantity, price)
SELECT @order_id, 5, 11, 1, 105000
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM order_details WHERE order_id = @order_id AND product_id = 5
);

INSERT INTO donations (order_id, amount)
SELECT @order_id, 15750.00
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM donations WHERE order_id = @order_id
);
