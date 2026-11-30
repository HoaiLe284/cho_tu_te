USE chotute_db;
DELIMITER //

CREATE PROCEDURE DangNhap(IN p_email VARCHAR(100), IN p_password VARCHAR(255))
BEGIN
    SELECT id, full_name, role FROM users WHERE email = p_email AND password = p_password;
END //

CREATE PROCEDURE DangKy(IN p_full_name VARCHAR(100), IN p_email VARCHAR(100), IN p_phone VARCHAR(20), IN p_password VARCHAR(255), IN p_role VARCHAR(20))
BEGIN
    INSERT INTO users (full_name, email, phone, password, role) VALUES (p_full_name, p_email, p_phone, p_password, p_role);
    SELECT 'Đăng ký thành công' AS ThongBao;
END //

DROP PROCEDURE IF EXISTS DangBanSanPham //

CREATE PROCEDURE DangBanSanPham(
    IN p_seller_id INT, 
    IN p_name VARCHAR(200), 
    IN p_price DECIMAL(10,2), 
    IN p_quantity INT, 
    IN p_story TEXT, 
    IN p_donation_percent INT
)
BEGIN
    IF p_story IS NULL OR TRIM(p_story) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Bắt buộc phải nhập câu chuyện sản phẩm!';
    ELSE
        INSERT INTO products (seller_id, name, price, quantity, story, donation_percent, status) 
        VALUES (p_seller_id, p_name, p_price, p_quantity, p_story, p_donation_percent, 'pending');
        SELECT 'Đăng bán thành công, chờ duyệt' AS ThongBao;
    END IF;
END //

CREATE PROCEDURE ThemVaoGioHang(IN p_user_id INT, IN p_product_id INT, IN p_color_id INT, IN p_quantity INT)
BEGIN
    INSERT INTO cart_items (user_id, product_id, color_id, quantity) VALUES (p_user_id, p_product_id, p_color_id, p_quantity);
    SELECT 'Đã thêm vào giỏ hàng' AS ThongBao;
END //

CREATE PROCEDURE ThanhToanDonHang(IN p_customer_id INT, IN p_receiver_name VARCHAR(100), IN p_receiver_phone VARCHAR(20), IN p_shipping_address TEXT, IN p_product_id INT, IN p_quantity INT, OUT p_thong_bao VARCHAR(255))
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_donation_percent INT;
    DECLARE v_total_amount DECIMAL(10,2);
    DECLARE v_donation_amount DECIMAL(10,2);
    DECLARE v_order_id INT;
    
    SELECT price, donation_percent INTO v_price, v_donation_percent FROM products WHERE id = p_product_id;
    SET v_total_amount = v_price * p_quantity;
    SET v_donation_amount = (v_total_amount * v_donation_percent) / 100;
    
    START TRANSACTION;
    INSERT INTO orders (customer_id, receiver_name, receiver_phone, shipping_address, total_amount, status) 
    VALUES (p_customer_id, p_receiver_name, p_receiver_phone, p_shipping_address, v_total_amount, 'pending');
    SET v_order_id = LAST_INSERT_ID();
    
    INSERT INTO order_details (order_id, product_id, quantity, price) VALUES (v_order_id, p_product_id, p_quantity, v_price);
    INSERT INTO donations (order_id, amount) VALUES (v_order_id, v_donation_amount);
    COMMIT;
    
    SET p_thong_bao = CONCAT('Thành công! Mã đơn: ', v_order_id, '. Tổng: ', v_total_amount, 'đ. Quỹ: ', v_donation_amount, 'đ.');
END //

DELIMITER ;
