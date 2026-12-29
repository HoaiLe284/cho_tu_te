USE chotute_db;
SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET status = 'approved'
WHERE id = 5 AND status = 'pending';

UPDATE products
SET price = 145000,
    quantity = 5
WHERE id = 3;

UPDATE users
SET full_name = 'Trần Thị B (Đã cập nhật)',
    phone = '0909111222'
WHERE id = 4;

UPDATE orders
SET status = 'completed'
WHERE id = 4;

UPDATE cart_items
SET quantity = 2
WHERE id = 1 AND id > 0;

SET SQL_SAFE_UPDATES = 1;
