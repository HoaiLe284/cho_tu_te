USE chotute_db;

INSERT INTO users (id, full_name, email, phone, password, role) VALUES
(1, 'Quản trị viên', 'admin@gmail.com', '0123456789', '123', 'admin'),
(2, 'Nguyễn Quỳnh Chi', 'chi@gmail.com', '0987654321', '123', 'seller'),
(3, 'Dư Phương Anh', 'anh@gmail.com', '0912345678', '123', 'customer'),
(4, 'Trần Thị B', 'tranb@gmail.com', '0909111222', '123', 'customer'),
(5, 'Đoàn Thu Huyền', 'huyen@gmail.com', '0933222111', '123', 'customer'),
(6, 'Hứa Hồng Nhung', 'nhung@gmail.com', '0944333222', '123', 'customer');


INSERT INTO products 
(id, seller_id, name, price, quantity, story, donation_percent, video_url, status) 
VALUES
(1, 2, 'Móc khóa bùa bình an Mèo & Thỏ', 35000, 10,
 'Được khâu tay tỉ mỉ từ từng mảnh vải nỉ để cầu chúc bình an, may mắn cho các em nhỏ tại mái ấm. Mỗi chiếc móc khóa bán ra là một lời chúc tốt lành gửi đến các em nhỏ vùng cao mùa đông này.',
 10, 'video-moc-khoa-meo-tho.mp4', 'approved'),

(2, 2, 'Bó hoa vải bông', 120000, 5,
 'Được tái chế từ vải vụn cotton sạch bởi xưởng may của người khuyết tật, gửi gắm thông điệp sống xanh bền vững và tiếp thêm động lực cho những người lao động yếu thế.',
 10, 'video-bo-hoa-vai-bong.mp4', 'approved'),

(3, 2, 'Túi xách len móc phối nơ coquette', 145000, 2,
 'Thành quả 8 giờ đan tay của sinh viên tình nguyện nhằm gây quỹ từ sách cho trẻ em vùng cao. Chiếc túi nhỏ xinh phối nơ hồng pastel phù hợp đi chơi, đi học.',
 15, 'video-tui-xach-len.mp4', 'approved'),

(4, 2, 'Móc khóa len đôi gấu Teddy', 65000, 15,
 'Đan thủ công từ len sợi nhỏ, mỗi cặp gấu bán ra góp thêm một suất ăn ấm áp cho trẻ em khó khăn. Gấu màu nâu socola và gấu váy nơ hồng xinh xắn.',
 10, 'video-gau-teddy.mp4', 'approved'),

(5, 2, 'Móc khóa len Cừu xinh xắn', 105000, 12,
 'Chú cừu len trắng mềm mại được đan tỉ mỉ, là món quà nhỏ xinh góp phần ủng hộ quỹ thiện nguyện.',
 15, NULL, 'pending');


INSERT INTO product_colors (id, product_id, color_name) VALUES
(1, 1, 'Vàng kem (May mắn)'),
(2, 1, 'Xanh băng (Bình an)'),
(3, 1, 'Xanh dương đậm (Vui vẻ)'),
(4, 1, 'Xanh lá mạ (Suôn sẻ)'),

(5, 2, 'Xanh dương caro'),
(6, 2, 'Trắng chấm bi'),
(7, 2, 'Xanh than'),
(8, 3, 'Trắng kem phối nơ hồng pastel'),

(9, 4, 'Nâu socola (Gấu trơn)'),
(10, 4, 'Gấu váy nơ hồng'),

(11, 5, 'Trắng kem');


INSERT INTO product_images (id, product_id, image_url) VALUES
(1, 1, 'moc-khoa-meo-tho-1.jpg'),
(2, 1, 'moc-khoa-meo-tho-2.jpg'),

(3, 2, 'bo-hoa-vai-bong-1.jpg'),
(4, 2, 'bo-hoa-vai-bong-2.jpg'),

(5, 3, 'tui-xach-len-1.jpg'),
(6, 3, 'tui-xach-len-2.jpg'),

(7, 4, 'moc-khoa-gau-teddy-1.jpg'),
(8, 4, 'moc-khoa-gau-teddy-2.jpg'),

(9, 5, 'moc-khoa-cuu-1.jpg');

INSERT INTO cart_items (id, user_id, product_id, color_id, quantity) VALUES
(1, 3, 1, 1, 1),  -- Móc khóa bùa bình an Mèo & Thỏ - 35.000đ
(2, 3, 2, 5, 1);  -- Bó hoa vải bông - 120.000đ


INSERT INTO orders 
(id, customer_id, receiver_name, receiver_phone, shipping_address, total_amount, expected_delivery_date, status)
VALUES
-- Đơn 1: Dư Phương Anh mua giống giỏ hàng (155k) - đã hoàn thành
(1, 3, 'Dư Phương Anh', '0912345678', 'Hà Nội', 155000, '2026-12-20', 'completed'),

-- Đơn 2: Trần Thị B mua Túi xách len - đã hoàn thành
(2, 4, 'Trần Thị B', '0909111222', 'TP.HCM', 145000, '2026-12-22', 'completed'),

-- Đơn 3: Đoàn Thu Huyền mua 2 Gấu Teddy - đã hoàn thành
(3, 5, 'Đoàn Thu Huyền', '0933222111', 'Đà Nẵng', 130000, '2026-12-23', 'completed'),

-- Đơn 4: Hứa Hồng Nhung mua Móc khóa Cừu - đang chờ duyệt
(4, 6, 'Hứa Hồng Nhung', '0944333222', 'Cần Thơ', 105000, '2026-12-28', 'pending'),

-- Đơn 5: Đơn quỹ cộng đồng tích lũy từ các chiến dịch trước (để tổng quỹ đúng 1.250.000đ)
(5, 4, 'Quỹ thiện nguyện tích lũy', '0909111222', 'Chợ Tử Tế', 1199750, '2026-12-01', 'completed');

INSERT INTO order_details (id, order_id, product_id, color_id, quantity, price) VALUES
-- Đơn 1
(1, 1, 1, 1, 1, 35000),
(2, 1, 2, 5, 1, 120000),

-- Đơn 2
(3, 2, 3, 8, 1, 145000),

-- Đơn 3
(4, 3, 4, 9, 2, 65000),

-- Đơn 4
(5, 4, 5, 11, 1, 105000);


INSERT INTO donations (id, order_id, amount) VALUES
(1, 1, 15500.00),      -- 35k*10% + 120k*10% = 3.5k + 12k
(2, 2, 21750.00),      -- 145k * 15%
(3, 3, 13000.00),      -- 130k * 10%
(4, 5, 1199750.00);    -- Phần tích lũy còn lại

-- Tổng: 15.500 + 21.750 + 13.000 + 1.199.750 = 1.250.000 VNĐ
