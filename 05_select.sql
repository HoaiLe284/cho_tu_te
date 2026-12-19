USE chotute_db;

--  Tìm kiếm sản phẩm theo tên và phân loại giá
SELECT p.id, p.name, p.price,
       CASE WHEN p.price < 50000 THEN 'Giá rẻ'
            WHEN p.price BETWEEN 50000 AND 100000 THEN 'Trung bình'
            ELSE 'Cao cấp' END AS PhanLoaiGia
FROM products p
WHERE p.name LIKE CONCAT('%', '<tu_khoa_tim_kiem>', '%')
  AND p.status = 'approved'
ORDER BY p.price ASC;

--  Đếm người dùng theo vai trò 
SELECT role AS VaiTro, COUNT(id) AS SoLuong,
       ROUND(COUNT(id) * 100.0 / (SELECT COUNT(*) FROM users), 2) AS TyLePhanTram
FROM users
GROUP BY role;

--  Thống kê tổng quan cho Admin 
SELECT (SELECT COUNT(*) FROM users) AS TongNguoiDung,
       (SELECT COUNT(*) FROM products) AS TongSanPham,
       (SELECT COUNT(*) FROM products WHERE status = 'pending') AS SanPhamChoDuyet,
       (SELECT COUNT(*) FROM orders) AS TongDonHang,
       (SELECT IFNULL(SUM(total_amount), 0) FROM orders WHERE status = 'completed') AS TongDoanhThu,
       (SELECT IFNULL(SUM(amount), 0) FROM donations) AS TongQuyTuThien;

--  Sản phẩm có giá cao hơn mức trung bình
SELECT name AS TenSanPham, price AS Gia,
       (SELECT ROUND(AVG(price), 2) FROM products) AS GiaTrungBinh
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

--  Khách hàng chưa từng mua đơn nào
SELECT u.id, u.full_name, u.email, u.phone, u.created_at
FROM users u
WHERE u.role = 'customer'
  AND u.id NOT IN (SELECT customer_id FROM orders);

--  Thống kê doanh thu và quỹ theo từng tháng trong năm
SELECT YEAR(o.order_date) AS Nam, MONTH(o.order_date) AS Thang,
       COUNT(o.id) AS SoDonHang, SUM(o.total_amount) AS DoanhThu,
       IFNULL((SELECT SUM(d.amount) FROM donations d
               JOIN orders o2 ON d.order_id = o2.id
               WHERE YEAR(o2.order_date) = YEAR(o.order_date)
                 AND MONTH(o2.order_date) = MONTH(o.order_date)), 0) AS QuyTrongThang
FROM orders o
WHERE o.status = 'completed'
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY Nam, Thang;

--  Sản phẩm chưa bao giờ bán được
SELECT p.id, p.name, p.price, p.status
FROM products p
WHERE p.id NOT IN (SELECT DISTINCT product_id FROM order_details);