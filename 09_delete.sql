USE chotute_db;
-- Lấy lại biến từ dữ liệu
SET @product_id = (
    SELECT id FROM products WHERE seller_id = 2 AND name = 'Móc khóa len mèo may mắn' LIMIT 1
);

-- Xóa dòng giỏ hàng số 1
DELETE FROM cart_items
WHERE id = 1;

--  Xóa sản phẩm vừa thêm khỏi giỏ hàng khách số 4
DELETE FROM cart_items
WHERE user_id = 4 AND product_id = @product_id AND id > 0;

--  Xóa ảnh phụ số 3 (tui-len-1.jpg của sản phẩm 2)
DELETE FROM product_images
WHERE id = 3;

--  Xóa màu sắc số 4 (màu Nâu của Gấu Teddy)
DELETE FROM product_colors
WHERE id = 4;

-- Xóa sản phẩm chờ duyệt chưa từng bán và chưa có ảnh/màu
DELETE FROM products
WHERE id > 0
  AND status = 'pending'
  AND id NOT IN (SELECT DISTINCT product_id FROM order_details)
  AND id NOT IN (SELECT DISTINCT product_id FROM product_colors)
  AND id NOT IN (SELECT DISTINCT product_id FROM product_images);