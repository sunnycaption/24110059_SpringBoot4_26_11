-- =============================================
-- Database: SpringBoot4DB
-- Spring Boot 4 + JSP/JSTL + SQL Server
-- Student ID: 24110059
-- =============================================

-- Create database if not exists
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'SpringBoot4DB')
BEGIN
    CREATE DATABASE SpringBoot4DB;
END
GO

USE SpringBoot4DB;
GO

-- Drop existing tables if they exist
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
IF OBJECT_ID('dbo.Category', 'U') IS NOT NULL DROP TABLE dbo.Category;
GO

-- Create Users table
CREATE TABLE Users (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    fullname NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    phone NVARCHAR(20),
    role NVARCHAR(10) NOT NULL DEFAULT 'USER',
    active BIT NOT NULL DEFAULT 1
);
GO

-- Create Category table
CREATE TABLE Category (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL,
    code NVARCHAR(50),
    images NVARCHAR(255),
    status BIT NOT NULL DEFAULT 1
);
GO

-- =============================================
-- INSERT SAMPLE DATA
-- Password for all accounts: 123456 (BCrypt hashed)
-- BCrypt hash of "123456": $2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm
-- =============================================

-- Insert Users (12 records)
-- admin / 123456 (role: ADMIN)
-- user01 / 123456 (role: USER)
INSERT INTO Users (username, password, fullname, email, phone, role, active) VALUES
('admin', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Administrator', 'admin@myclass.com', '0901234567', 'ADMIN', 1),
('user01', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Nguyen Van A', 'user01@myclass.com', '0912345678', 'USER', 1),
('user02', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Tran Thi B', 'user02@myclass.com', '0923456789', 'USER', 1),
('user03', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Le Van C', 'user03@myclass.com', '0934567890', 'USER', 1),
('user04', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Pham Thi D', 'user04@myclass.com', '0945678901', 'USER', 1),
('user05', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Hoang Van E', 'user05@myclass.com', '0956789012', 'USER', 1),
('user06', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Vo Thi F', 'user06@myclass.com', '0967890123', 'USER', 0),
('user07', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Dang Van G', 'user07@myclass.com', '0978901234', 'USER', 1),
('user08', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Bui Thi H', 'user08@myclass.com', '0989012345', 'USER', 1),
('admin02', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Admin Manager', 'admin02@myclass.com', '0990123456', 'ADMIN', 1),
('user09', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Ngo Van I', 'user09@myclass.com', '0901122334', 'USER', 1),
('user10', '$2a$10$iThYT8zrAUNHgCFXJyc4e.Lsd/yBsepHuMvvddNolnvfPZI2Rv.Xm', N'Do Thi K', 'user10@myclass.com', '0912233445', 'USER', 1);
GO

-- Insert Categories (12 records)
INSERT INTO Category (category_name, code, images, status) VALUES
(N'Laptop', 'LAP', 'laptop.png', 1),
(N'Smartphone', 'PHO', 'smartphone.png', 1),
(N'Tablet', 'TAB', 'tablet.png', 1),
(N'Desktop PC', 'DES', 'desktop.png', 1),
(N'Monitor', 'MON', 'monitor.png', 1),
(N'Keyboard', 'KEY', 'keyboard.png', 1),
(N'Mouse', 'MOU', 'mouse.png', 1),
(N'Headphone', 'HEA', 'headphone.png', 1),
(N'Speaker', 'SPE', 'speaker.png', 1),
(N'Webcam', 'WEB', 'webcam.png', 0),
(N'Printer', 'PRI', 'printer.png', 1),
(N'Router', 'ROU', 'router.png', 1);
GO

PRINT 'Sample data inserted successfully!';
PRINT 'Login accounts:';
PRINT '  admin / 123456 (Role: ADMIN)';
PRINT '  user01 / 123456 (Role: USER)';
GO
