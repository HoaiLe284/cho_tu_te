USE chotute_db;

--  Thêm người dùng (Admin, Người bán, Người mua)
INSERT INTO users (full_name, email, phone, password, role) VALUES 
('Quản trị viên', 'admin@gmail.com', '0123456789', '123', 'admin'),
('Nguyễn Quỳnh Chi', 'chi@gmail.com', '0987654321', '123', 'seller'),
('Dư Phương Anh', 'anh@gmail.com', '0912345678', '123', 'customer'),
('Trần Thị B', 'tranb@gmail.com', '0909111222', '123', 'customer');

--  Thêm sản phẩm mẫu
INSERT INTO products (seller_id, name, price, quantity, story, donation_percent, status) VALUES 
(2, 'Móc khóa Bùa Bình An', 35000, 10, 'Khâu tay tỉ mỉ từ vải nỉ, mang lại may mắn.', 10, 'approved'),
(2, 'Túi xách len móc', 145000, 2, 'Đan tay 8 giờ, thích hợp đi chơi.', 10, 'approved'),
(2, 'Gấu Teddy mini', 65000, 15, 'Gấu đan len thủ công.', 10, 'pending');

--  Thêm màu sắc cho sản phẩm
INSERT INTO product_colors (product_id, color_name) VALUES 
(1, 'Vàng kem'), (1, 'Xanh băng'), (2, 'Trắng kem'), (3, 'Nâu');

--  Thêm ảnh phụ cho sản phẩm
INSERT INTO product_images (product_id, image_url) VALUES 
(1, 'moc-khoa-1.jpg'), (1, 'moc-khoa-2.jpg'), (2, 'tui-len-1.jpg');

--  Thêm dữ liệu giỏ hàng mẫu
INSERT INTO cart_items (user_id, product_id, color_id, quantity) VALUES 
(3, 1, 1, 2);

--  Thêm đơn hàng mẫu
INSERT INTO orders (customer_id, receiver_name, receiver_phone, shipping_address, total_amount, expected_delivery_date, status) VALUES 
(3, 'Dư Phương Anh', '0912345678', 'Hà Nội', 70000, '2026-12-10', 'completed');

--  Thêm chi tiết đơn hàng
INSERT INTO order_details (order_id, product_id, color_id, quantity, price) VALUES 
(1, 1, 1, 2, 35000);

--  Thêm quỹ từ thiện mẫu
INSERT INTO donations (order_id, amount) VALUES 
(1, 7000.00);