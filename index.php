<?php
$conn = new mysqli("localhost", "root", "", "chotute_db", 3307);
$conn->set_charset("utf8mb4");

if ($conn->connect_error) {
    die("Kết nối thất bại: " . $conn->connect_error);
}

$result = $conn->query("SELECT * FROM products WHERE status = 'approved'");
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chợ Tử Tế</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">Sản phẩm mới nhất</h2>
        <div class="row">
            <?php while($row = $result->fetch_assoc()): ?>
                <div class="col-md-4">
                    <div class="card mb-4 shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title"><?= $row['name'] ?></h5>
                            <p class="text-danger fw-bold"><?= number_format($row['price']) ?> VNĐ</p>
                            <p class="text-muted"><small>Quỹ từ thiện: <?= $row['donation_percent'] ?>%</small></p>
                            <a href="#" class="btn btn-outline-danger w-100">Xem chi tiết</a>
                        </div>
                    </div>
                </div>
            <?php endwhile; ?>
        </div>
    </div>
</body>
</html>