USE chotute_db;
DELIMITER //

CREATE PROCEDURE DuyetSanPham(IN p_product_id INT, IN p_action VARCHAR(20))
BEGIN
    UPDATE products SET status = p_action WHERE id = p_product_id;
    SELECT CONCAT('Đã cập nhật trạng thái sản phẩm thành: ', p_action) AS ThongBao;
END //

CREATE PROCEDURE XemChiTietSanPham(IN p_product_id INT)
BEGIN
    SELECT p.name, p.price, p.story, p.donation_percent, u.full_name AS NguoiBan
    FROM products p JOIN users u ON p.seller_id = u.id WHERE p.id = p_product_id;
    
    SELECT image_url FROM product_images WHERE product_id = p_product_id;
    SELECT color_name FROM product_colors WHERE product_id = p_product_id;
END //

CREATE PROCEDURE ThongKeAdmin()
BEGIN
    SELECT COUNT(id) AS TongDonHang FROM orders;
    SELECT IFNULL(SUM(amount), 0) AS TongQuyTuThien FROM donations;
    SELECT COUNT(id) AS TongNguoiDung FROM users;
END //

DELIMITER ;
