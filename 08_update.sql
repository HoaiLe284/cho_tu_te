USE chotute_db;

-- Lấy lại biến từ dữ liệu để file chạy độc lập được
SET @product_id = (
    SELECT id FROM products WHERE seller_id = 2 AND name = 'Móc khóa len mèo may mắn' LIMIT 1
);
SET @order_id = (
    SELECT id FROM orders
    WHERE customer_id = 3 AND receiver_name = 'Dư Phương Anh'
      AND expected_delivery_date = '2026-12-25'
    LIMIT 1
);

-- Câu 24: Admin duyệt sản phẩm số 3 (Gấu Teddy mini)
UPDATE products
SET status = 'approved'
WHERE id = 3 AND status = 'pending';

--  Cập nhật giá và số lượng sản phẩm số 2
UPDATE products
SET price = 150000, quantity = 5
WHERE id = 2;

--  Cập nhật thông tin người dùng số 4
UPDATE users
SET full_name = 'Trần Thị B (Đã cập nhật)', phone = '0909111222'
WHERE id = 4;

--  Cập nhật trạng thái đơn hàng vừa tạo thành đã hoàn thành
UPDATE orders
SET status = 'completed'
WHERE id = @order_id AND id > 0;

--  Cập nhật số lượng trong giỏ hàng khách số 4
UPDATE cart_items
SET quantity = 3
WHERE user_id = 4 AND product_id = @product_id AND id > 0;