/*Hiện tại cột Email cho phép giá trị NULL. Khi bộ phận Marketing chạy chiến dịch, hệ thống gửi email không xử lý được các dòng trống (null), dẫn đến lỗi crash.
Cột Age hiện tại chỉ định dạng kiểu INT mà không có giới hạn giá trị. Điều này dẫn đến việc dữ liệu rác như số âm (-5) có thể lọt vào, gây sai lệch logic nghiệp vụ.
Ràng buộc UNIQUE cho cột Email (Bổ sung)
Để tránh việc một khách hàng bị gửi email chúc mừng nhiều lần do trùng lặp dữ liệu, cột Email nên là duy nhất.*/

CREATE DATABASE MarketingSystem;

USE MarketingSystem;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName   VARCHAR(100),
    Email      VARCHAR(100), 
    Age        INT
);
DELETE FROM CUSTOMERS WHERE Email IS NULL OR Age < 0 OR FullName IS NULL;

ALTER TABLE CUSTOMERS
    MODIFY COLUMN FullName VARCHAR(100) NOT NULL,
    MODIFY COLUMN Email    VARCHAR(100) NOT NULL,
    ADD CONSTRAINT uq_customer_email UNIQUE (Email),
    ADD CONSTRAINT chk_customer_age  CHECK (Age >= 0);
