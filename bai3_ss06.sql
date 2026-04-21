/* 
Gom theo user_id
Đếm:
Tổng đơn → COUNT(*)
Đơn hủy → SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
Lọc bằng HAVING
*/
USE sesion06;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(20)
);
INSERT INTO Bookings (user_id, status) VALUES
(1,'SUCCESS'), (1,'SUCCESS'), (1,'SUCCESS'), (1,'SUCCESS'),
(1,'SUCCESS'), (1,'SUCCESS'), (1,'SUCCESS'), (1,'SUCCESS'),
(1,'CANCELLED'), (1,'CANCELLED'), (1,'CANCELLED'),
(1,'CANCELLED'), (1,'CANCELLED'), (1,'CANCELLED'),

(2,'SUCCESS'), (2,'SUCCESS'), (2,'SUCCESS'), (2,'SUCCESS'),
(2,'SUCCESS'), (2,'SUCCESS'), (2,'SUCCESS'), (2,'SUCCESS'),
(2,'CANCELLED'), (2,'CANCELLED'),

(3,'CANCELLED'), (3,'CANCELLED'), (3,'CANCELLED');
-- SQL hoàn chỉnh
SELECT 
    user_id
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;