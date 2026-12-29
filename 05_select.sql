USE chotute_db;

SELECT p.id, p.name, p.price,
       CASE WHEN p.price < 50000 THEN 'Giá rẻ'
            WHEN p.price BETWEEN 50000 AND 100000 THEN 'Trung bình'
            ELSE 'Cao cấp' END AS PhanLoaiGia
FROM products p
WHERE p.status = 'approved'
ORDER BY p.price ASC;

SELECT * FROM products
WHERE name LIKE '%Túi%' AND status = 'approved';

SELECT role AS VaiTro, COUNT(id) AS SoLuong,
       ROUND(COUNT(id) * 100.0 / (SELECT COUNT(*) FROM users), 2) AS TyLePhanTram
FROM users
GROUP BY role;

SELECT (SELECT COUNT(*) FROM users) AS TongNguoiDung,
       (SELECT COUNT(*) FROM products) AS TongSanPham,
       (SELECT COUNT(*) FROM products WHERE status = 'pending') AS SanPhamChoDuyet,
       (SELECT COUNT(*) FROM orders) AS TongDonHang,
       (SELECT IFNULL(SUM(total_amount), 0) FROM orders WHERE status = 'completed') AS TongDoanhThu,
       (SELECT IFNULL(SUM(amount), 0) FROM donations) AS TongQuyTuThien;


SELECT name AS TenSanPham, price AS Gia,
       (SELECT ROUND(AVG(price), 2) FROM products) AS GiaTrungBinh
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

SELECT u.id, u.full_name, u.email, u.phone, u.created_at
FROM users u
WHERE u.role = 'customer'
  AND u.id NOT IN (SELECT customer_id FROM orders);

SELECT p.id, p.name, p.price, p.status
FROM products p
WHERE p.id NOT IN (SELECT DISTINCT product_id FROM order_details);
