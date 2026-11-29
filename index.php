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
    <title>Chợ Tử Tế - Giao diện mẫu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .card-img-top { height: 200px; object-fit: cover; }
        .story-text { font-style: italic; color: #666; font-size: 14px; background-color: #f8f9fa; padding: 10px; border-radius: 5px; border-left: 3px solid #dc3545; }
    </style>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="text-center mb-4 text-danger fw-bold">Sản phẩm mới nhất</h2>
        <div class="row">
            <?php while($row = $result->fetch_assoc()): ?>
                <div class="col-md-4 mb-4">
                    <div class="card shadow-sm h-100">
                        <div class="bg-secondary text-white d-flex justify-content-center align-items-center" style="height: 200px;">
                            <span>Hình ảnh sản phẩm</span>
                        </div>
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title fw-bold"><?= $row['name'] ?></h5>
                            <p class="text-danger fw-bold fs-5"><?= number_format($row['price']) ?> VNĐ</p>
                            <p class="text-success mb-2"><small>Quỹ từ thiện: <?= $row['donation_percent'] ?>%</small></p>
                            
                            <div class="story-text mb-3">
                                "<?= $row['story'] ?>"
                            </div>
                            
                            <a href="#" class="btn btn-outline-danger w-100 mt-auto">Xem chi tiết</a>
                        </div>
                    </div>
                </div>
            <?php endwhile; ?>
        </div>
    </div>
</body>
</html>
