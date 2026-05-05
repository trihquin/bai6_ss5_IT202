CREATE DATABASE Admin;
USE Admin;

CREATE TABLE Orders (
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    OrderName VARCHAR(100),
    total_amount DECIMAL(12,0),
    note VARCHAR(255),
    status VARCHAR(20)
);

DROP TABLE Orders;


INSERT INTO Orders (OrderName, total_amount, note, status, user_id)
VALUES
('Order 1', 10000000, 'Giao gấp cho khách', 'COMPLETED', 1),
('Order 2', 2000000, 'Đơn gấp cần xử lý nhanh', 'PENDING', 2),
('Order 3', 150000, 'Hệ thống tạo', 'PENDING', NULL),
('Order 4', 300000, 'Auto generate đơn test', 'CANCELLED', NULL),
('Order 5', 120000, 'Đơn gấp từ hệ thống', 'PENDING', NULL),
('Order 6', 180000, 'Giao bình thường', 'COMPLETED', 3),
('Order 7', 220000, 'Khách đặt thường', 'CANCELLED', 4),
('Order 8', 175000, 'Cần giao gấp', 'COMPLETED', 5),
('Order 9', 250000, 'Test hệ thống', 'PENDING', NULL),
('Order 10', 13000000, 'Không gấp', 'COMPLETED', 6),
('Order 11', 9000000, 'Giao hàng gấp trong ngày', 'PENDING', 7),
('Order 12', 210000, 'Auto order', 'CANCELLED', NULL),
('Order 13', 160000, 'Đơn tiêu chuẩn', 'COMPLETED', 8),
('Order 14', 280000, 'Ship gấp giúp khách', 'PENDING', 9),
('Order 15', 14000000, 'System order', 'PENDING', NULL),
('Order 16', 110000, 'Không yêu cầu đặc biệt', 'COMPLETED', 10),
('Order 17', 2300000, 'Gấp - khách cần ngay', 'CANCELLED', 11),
('Order 18', 1700000, 'Generated order', 'PENDING', NULL),
('Order 19', 2600000, 'Đơn thường', 'COMPLETED', 12),
('Order 20', 1500000, 'Giao gấp buổi tối', 'PENDING', 13),
('Order 21', 500000, 'Giao nhanh', 'PENDING', 1),
('Order 22', 750000, 'Đơn thường', 'COMPLETED', 2),
('Order 23', 1250000, 'Giao gấp sáng', 'PENDING', NULL),
('Order 24', 3000000, 'VIP order', 'COMPLETED', 3),
('Order 25', 450000, 'Test auto', 'CANCELLED', NULL),
('Order 26', 800000, 'Khách quen', 'PENDING', 4),
('Order 27', 2200000, 'Giao nhanh', 'COMPLETED', 5),
('Order 28', 1750000, 'Hệ thống tạo', 'PENDING', NULL),
('Order 29', 990000, 'Đơn tiêu chuẩn', 'COMPLETED', 6),
('Order 30', 410000, 'Ship nhanh', 'CANCELLED', NULL),
('Order 31', 600000, 'Giao thường', 'PENDING', 7),
('Order 32', 7200000, 'Đơn VIP', 'COMPLETED', 8),
('Order 33', 1500000, 'Giao gấp', 'PENDING', NULL),
('Order 34', 200000, 'Test', 'CANCELLED', NULL),
('Order 35', 350000, 'Khách đặt', 'COMPLETED', 9),
('Order 36', 1800000, 'Ship trong ngày', 'PENDING', 10),
('Order 37', 2700000, 'Đơn thường', 'COMPLETED', 11),
('Order 38', 900000, 'Auto generate', 'PENDING', NULL),
('Order 39', 100000, 'Đơn nhỏ', 'COMPLETED', 12),
('Order 40', 4200000, 'Gấp', 'CANCELLED', NULL),
('Order 41', 520000, 'Ship nhanh', 'PENDING', 13),
('Order 42', 880000, 'Khách quen', 'COMPLETED', 1),
('Order 43', 1900000, 'Đơn lớn', 'PENDING', NULL),
('Order 44', 2500000, 'VIP', 'COMPLETED', 2),
('Order 45', 310000, 'Test đơn', 'CANCELLED', NULL),
('Order 46', 670000, 'Đơn thường', 'PENDING', 3),
('Order 47', 780000, 'Giao nhanh', 'COMPLETED', 4),
('Order 48', 1650000, 'System', 'PENDING', NULL),
('Order 49', 2100000, 'Giao gấp', 'COMPLETED', 5),
('Order 50', 130000, 'Đơn nhỏ', 'CANCELLED', NULL),
('Order 51', 980000, 'Khách đặt', 'PENDING', 6),
('Order 52', 1230000, 'Giao thường', 'COMPLETED', 7),
('Order 53', 4500000, 'VIP order', 'PENDING', NULL),
('Order 54', 275000, 'Auto', 'CANCELLED', NULL),
('Order 55', 330000, 'Đơn tiêu chuẩn', 'COMPLETED', 8),
('Order 56', 1600000, 'Gấp', 'PENDING', 9),
('Order 57', 210000, 'Đơn nhỏ', 'COMPLETED', 10),
('Order 58', 5000000, 'Đơn lớn', 'PENDING', NULL),
('Order 59', 1450000, 'Ship nhanh', 'COMPLETED', 11),
('Order 60', 390000, 'Test hệ thống', 'CANCELLED', NULL);


SELECT *,
CASE
	WHEN total_amount > 4000000 THEN 'Nguy hiểm'
    ELSE 'Bình thường'
END AS Alert_Level
FROM Orders
WHERE 
    (total_amount BETWEEN 2000000 AND 5000000)
    AND status != 'CANCELLED'
    AND (note LIKE '%gấp%' OR user_id IS NULL )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;
