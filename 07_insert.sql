USE chotute_db;
-- Thêm người dùng mới (Người mua) - chạy lại không lỗi trùng email
INSERT IGNORE INTO users (full_name, email, phone, password, role)
VALUES ('Lê Văn C', 'levanc@gmail.com', '0933444555', '123456', 'customer');

-- Thêm sản phẩm mới (Người bán ID=2, chờ duyệt)
INSERT INTO products (seller_id, name, price, quantity, story, donation_percent, status)
SELECT 2, 'Móc khóa len mèo may mắn', 45000, 8, 'Mèo may mắn tự làm thủ công.', 10, 'pending'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM products WHERE seller_id = 2 AND name = 'Móc khóa len mèo may mắn'
);

SET @product_id = (
    SELECT id FROM products WHERE seller_id = 2 AND name = 'Móc khóa len mèo may mắn' LIMIT 1
);

-- Thêm màu sắc cho sản phẩm vừa tạo
INSERT INTO product_colors (product_id, color_name)
SELECT @product_id, 'Màu Vàng Chanh'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM product_colors WHERE product_id = @product_id AND color_name = 'Màu Vàng Chanh'
);

-- Câu 19: Thêm ảnh phụ cho sản phẩm vừa tạo
INSERT INTO product_images (product_id, image_url)
SELECT @product_id, 'tui-len-2.jpg'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM product_images WHERE product_id = @product_id AND image_url = 'tui-len-2.jpg'
);

-- Câu 20: Thêm sản phẩm vào giỏ hàng khách số 4
INSERT INTO cart_items (user_id, product_id, color_id, quantity)
SELECT 4, @product_id, c.id, 1
FROM product_colors c
WHERE c.product_id = @product_id AND c.color_name = 'Màu Vàng Chanh'
  AND NOT EXISTS (
      SELECT 1 FROM cart_items ci
      WHERE ci.user_id = 4 AND ci.product_id = @product_id AND ci.color_id = c.id
  )
LIMIT 1;

-- Câu 21: Tạo đơn hàng cho khách số 3 (Dư Phương Anh)
INSERT INTO orders (customer_id, receiver_name, receiver_phone, shipping_address,
                    total_amount, expected_delivery_date, status)
SELECT 3, 'Dư Phương Anh', '0912345678', 'Hà Nội', 35000, '2026-12-25', 'pending'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM orders
    WHERE customer_id = 3 AND receiver_name = 'Dư Phương Anh'
      AND expected_delivery_date = '2026-12-25'
);

SET @order_id = (
    SELECT id FROM orders
    WHERE customer_id = 3 AND receiver_name = 'Dư Phương Anh'
      AND expected_delivery_date = '2026-12-25'
    LIMIT 1
);

-- Câu 22: Thêm chi tiết đơn hàng
INSERT INTO order_details (order_id, product_id, color_id, quantity, price)
SELECT @order_id, 1, 1, 1, 35000
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM order_details
    WHERE order_id = @order_id AND product_id = 1 AND color_id = 1
);

-- Câu 23: Thêm khoản quỹ từ thiện cho đơn vừa tạo
INSERT INTO donations (order_id, amount)
SELECT @order_id, 3500.00
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM donations WHERE order_id = @order_id
);