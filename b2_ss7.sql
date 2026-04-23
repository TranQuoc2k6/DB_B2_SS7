-- "Derived Table" (Bảng dẫn xuất) là gì? Tại sao chuẩn SQL lại bắt buộc phải thực hiện yêu cầu gắt gao này ở mệnh đề FROM?
-- Derived table là một câu SELECT viết trong FROM, tạo ra bảng tạm thời 
-- Vì bảng này không có tên, nên MySQL bắt buộc phải đặt alias

-- tính tổng số tiền mà hệ thống thu được được từ những học viên VIP ( những người có tổng chi tiêu cá nhân trên 10000000đ)
CREATE DATABASE b2_ss7;
USE b2_ss7;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(12,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students (full_name) VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D');

INSERT INTO payments (student_id, amount, payment_date) VALUES
(1, 5000000, '2025-01-01'),
(1, 6000000, '2025-02-01'),
(2, 3000000, '2025-01-05'),
(2, 2000000, '2025-02-10'),
(3, 7000000, '2025-01-03'),
(3, 5000000, '2025-03-01'),
(4, 1000000, '2025-01-07');

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;