USE chotute_db;

-- Khai báo biến phiên 
SET @ma_san_pham = 1;
SET @ma_khach_hang = 3;
SET @ma_don_hang = 1;
SET @so_san_pham_toi_thieu = 0;

--  Sản phẩm đã duyệt kèm tên người bán, số ảnh phụ, số màu sắc
SELECT p.id, p.name AS TenSanPham, p.price AS Gia, p.story AS CauChuyen,
       p.donation_percent AS PhanTramQuy, u.full_name AS NguoiBan,
       (SELECT COUNT(*) FROM product_images pi WHERE pi.product_id = p.id) AS SoAnhPhu,
       (SELECT COUNT(*) FROM product_colors pc WHERE pc.product_id = p.id) AS SoMauSac
FROM products p
JOIN users u ON p.seller_id = u.id
WHERE p.status = 'approved'
ORDER BY p.created_at DESC
LIMIT 10;  -- MariaDB không cho biến @ trong LIMIT, nên để số cụ thể

--  Chi tiết sản phẩm kèm người bán và tổng số đã bán
SELECT p.name AS TenSanPham, p.price AS Gia, p.story AS CauChuyen,
       p.donation_percent AS PhanTramQuy, u.full_name AS NguoiBan,
       u.email AS EmailNguoiBan,
       (SELECT IFNULL(SUM(od.quantity), 0) FROM order_details od WHERE od.product_id = p.id) AS TongDaBan
FROM products p
JOIN users u ON p.seller_id = u.id
WHERE p.id = @ma_san_pham;

--  Gộp ảnh phụ và màu sắc của sản phẩm
SELECT 'Ảnh phụ' AS Loai, image_url AS DuLieu FROM product_images WHERE product_id = @ma_san_pham
UNION ALL
SELECT 'Màu sắc' AS Loai, color_name AS DuLieu FROM product_colors WHERE product_id = @ma_san_pham;

--  Giỏ hàng chi tiết của một khách hàng
SELECT ci.id AS MaGioHang, u.full_name AS KhachHang, p.name AS TenSanPham,
       c.color_name AS MauSac, ci.quantity AS SoLuong, p.price AS DonGia,
       (ci.quantity * p.price) AS ThanhTien
FROM cart_items ci
JOIN users u ON ci.user_id = u.id
JOIN products p ON ci.product_id = p.id
JOIN product_colors c ON ci.color_id = c.id
WHERE ci.user_id = @ma_khach_hang;

--  Lịch sử mua hàng kèm tổng tiền và tiền quỹ của khách
SELECT u.full_name AS KhachHang, o.id AS MaDonHang, o.order_date AS NgayDat,
       o.total_amount AS TongTien, o.status AS TrangThai,
       IFNULL((SELECT d.amount FROM donations d WHERE d.order_id = o.id), 0) AS TienQuy
FROM orders o
JOIN users u ON o.customer_id = u.id
WHERE o.customer_id = @ma_khach_hang
ORDER BY o.order_date DESC;

-- Chi tiết một đơn hàng
SELECT od.id AS MaChiTiet, p.name AS TenSanPham, c.color_name AS MauSac,
       od.quantity AS SoLuong, od.price AS DonGia,
       (od.quantity * od.price) AS ThanhTien, p.donation_percent AS PhanTramQuy
FROM order_details od
JOIN products p ON od.product_id = p.id
JOIN product_colors c ON od.color_id = c.id
WHERE od.order_id = @ma_don_hang;

--  Top người bán có doanh thu cao nhất
SELECT u.full_name AS NguoiBan, COUNT(DISTINCT o.id) AS SoDonHang,
       SUM(od.quantity * od.price) AS TongDoanhThu,
       SUM(od.quantity * od.price * p.donation_percent / 100) AS TongQuyDaTrich
FROM users u
JOIN products p ON p.seller_id = u.id
JOIN order_details od ON od.product_id = p.id
JOIN orders o ON o.id = od.order_id
WHERE u.role = 'seller' AND o.status = 'completed'
GROUP BY u.id, u.full_name
ORDER BY TongDoanhThu DESC
LIMIT 3;  -- Để số cụ thể thay vì biến @

--  Người bán có nhiều hơn N sản phẩm được duyệt
SELECT u.full_name AS NguoiBan, COUNT(p.id) AS SoSanPhamDaDuyet,
       ROUND(AVG(p.price), 0) AS GiaTrungBinh
FROM users u
JOIN products p ON u.id = p.seller_id
WHERE p.status = 'approved'
GROUP BY u.id, u.full_name
HAVING COUNT(p.id) > @so_san_pham_toi_thieu;