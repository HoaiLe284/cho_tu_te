USE chotute_db;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM cart_items
WHERE id = 1;

DELETE FROM cart_items
WHERE user_id = 3 AND product_id = 1 AND id > 0;

DELETE FROM product_images
WHERE id = 16;

DELETE FROM product_colors
WHERE id = 18;

DELETE FROM product_images WHERE product_id = 12;
DELETE FROM product_colors WHERE product_id = 12;
DELETE FROM products
WHERE id = 12 AND status = 'pending';

SET SQL_SAFE_UPDATES = 1;
