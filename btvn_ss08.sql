CREATE DATABASE IF NOT EXISTS SalesManagement;
USE SalesManagement;

CREATE TABLE Category (
    MaDanhMuc INT PRIMARY KEY AUTO_INCREMENT,
    TenDanhMuc VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Customer (
    MaKhachHang INT PRIMARY KEY AUTO_INCREMENT,
    HoTen VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    GioiTinh TINYINT,
    NgaySinh DATE NOT NULL
);

CREATE TABLE Product (
    MaSanPham INT PRIMARY KEY AUTO_INCREMENT,
    TenSanPham VARCHAR(150) NOT NULL,
    GiaBan DECIMAL(18, 2) NOT NULL,
    MaDanhMuc INT,
    FOREIGN KEY (MaDanhMuc) REFERENCES Category(MaDanhMuc)
);

CREATE TABLE `Order` (
    MaDonHang INT PRIMARY KEY AUTO_INCREMENT,
    MaKhachHang INT,
    NgayDatHang DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (MaKhachHang) REFERENCES Customer(MaKhachHang)
);

CREATE TABLE Order_Detail (
    MaDonHang INT,
    MaSanPham INT,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18, 2) NOT NULL,
    PRIMARY KEY (MaDonHang, MaSanPham),
    FOREIGN KEY (MaDonHang) REFERENCES `Order`(MaDonHang),
    FOREIGN KEY (MaSanPham) REFERENCES Product(MaSanPham)
);

INSERT INTO Category (TenDanhMuc) VALUES ('Điện tử'), ('Gia dụng'), ('Thời trang'), ('Thực phẩm'), ('Sách');

INSERT INTO Customer (HoTen, Email, GioiTinh, NgaySinh) VALUES 
('Nguyen Van A', 'a@gmail.com', 1, '1995-05-10'),
('Tran Thi B', 'b@gmail.com', 0, '2002-12-20'),
('Le Van C', 'c@gmail.com', 1, '1990-01-15'),
('Pham Minh D', 'd@gmail.com', 1, '2005-08-30'),
('Hoang Anh E', 'e@gmail.com', 0, '1998-03-25');

INSERT INTO Product (TenSanPham, GiaBan, MaDanhMuc) VALUES 
('iPhone 15', 25000000, 1),
('Laptop Dell', 18000000, 1),
('Nồi cơm điện', 1200000, 2),
('Áo khoác', 500000, 3),
('Sữa tươi', 30000, 4);

INSERT INTO `Order` (MaKhachHang, NgayDatHang) VALUES 
(1, '2024-05-01'), (2, '2024-05-05'), (3, '2024-05-06'), (4, '2024-05-07'), (5, '2024-05-08');

INSERT INTO Order_Detail (MaDonHang, MaSanPham, SoLuong, DonGia) VALUES 
(1, 1, 1, 25000000), (2, 2, 1, 18000000), (3, 3, 1, 1200000), (4, 4, 2, 500000), (5, 5, 10, 30000);

UPDATE Product SET GiaBan = 24500000 WHERE MaSanPham = 1;
UPDATE Customer SET Email = 'new_email_b@gmail.com' WHERE MaKhachHang = 2;

DELETE FROM Order_Detail WHERE MaDonHang = 1 AND MaSanPham = 1;

DELETE FROM Order_Detail WHERE MaDonHang = 5;
DELETE FROM `Order` WHERE MaDonHang = 5;

SELECT HoTen, Email, 
       CASE GioiTinh WHEN 1 THEN 'Nam' ELSE 'Nữ' END AS GioiTinhVanBan
FROM Customer;

SELECT HoTen, (YEAR(NOW()) - YEAR(NgaySinh)) AS Tuoi
FROM Customer
ORDER BY Tuoi ASC
LIMIT 3;

SELECT o.MaDonHang, c.HoTen, o.NgayDatHang
FROM `Order` o
INNER JOIN Customer c ON o.MaKhachHang = c.MaKhachHang;

INSERT INTO Product (TenSanPham, GiaBan, MaDanhMuc) VALUES ('MacBook Air', 22000000, 1);
SELECT c.TenDanhMuc, COUNT(p.MaSanPham) AS SoLuongSP
FROM Category c
JOIN Product p ON c.MaDanhMuc = p.MaDanhMuc
GROUP BY c.TenDanhMuc
HAVING SoLuongSP >= 2;

SELECT * FROM Product WHERE GiaBan > (SELECT AVG(GiaBan) FROM Product);

SELECT * FROM Customer WHERE MaKhachHang NOT IN (SELECT DISTINCT MaKhachHang FROM `Order`);

SELECT p1.TenSanPham, p1.GiaBan, p1.MaDanhMuc
FROM Product p1
WHERE p1.GiaBan = (SELECT MAX(GiaBan) FROM Product p2 WHERE p2.MaDanhMuc = p1.MaDanhMuc);

SELECT HoTen FROM Customer 
WHERE MaKhachHang IN (
    SELECT MaKhachHang FROM `Order` WHERE MaDonHang IN (
        SELECT MaDonHang FROM Order_Detail WHERE MaSanPham IN (
            SELECT MaSanPham FROM Product WHERE MaDanhMuc = (
                SELECT MaDanhMuc FROM Category WHERE TenDanhMuc = 'Điện tử'
            )
        )
    )
);