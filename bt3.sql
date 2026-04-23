/* =============================================================================
   1. PHÂN TÍCH BÀI TOÁN (INPUT/OUTPUT):
      - Input: Bảng CUSTOMERS (Hàng triệu bản ghi, hàng chục cột).
      - Output: Chỉ lấy 2 cột FullName và Email theo yêu cầu của Sếp.
      - Sai lầm khi dùng SELECT *: Việc dùng SELECT * sẽ làm nghẽn "cổ chai" hệ thống 
        vì phải tải hàng chục cột dư thừa, gây chậm truy vấn và lãng phí tài nguyên.

   2. THIẾT KẾ GIẢI PHÁP LỌC (WHERE):
      - Khu vực: City = 'Hà Nội'.
      - Thời gian: LastPurchaseDate <= '2026-04-01' (Không mua hàng > 6 tháng).
      - Loại bỏ bẫy dữ liệu: 
         + Email IS NOT NULL: Tránh lỗi hệ thống gửi thư khi gặp email trống.
         + Status != 'Locked': Tránh gửi thư cho tài khoản đã bị khóa.
   =============================================================================
*/

-- BƯỚC 1: KHỞI TẠO CƠ SỞ DỮ LIỆU VÀ BẢNG MẪU
CREATE DATABASE IF NOT EXISTS marketing_db;
USE marketing_db;

CREATE TABLE IF NOT EXISTS CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20)
);

-- Chèn dữ liệu mẫu bao gồm cả các "Bẫy dữ liệu"
INSERT IGNORE INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),  -- Thỏa mãn
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),    -- Mới mua (Loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                -- Không Email (Loại)
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),  -- Bị khóa (Loại)
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');   -- Sai thành phố (Loại)


-- BƯỚC 2: CÂU LỆNH TRUY VẤN CHUẨN XÁC THEO YÊU CẦU 
SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
    City = 'Hà Nội'                            -- Điều kiện 1: Đúng khu vực
    AND LastPurchaseDate <= '2026-04-01'       -- Điều kiện 2: Trên 6 tháng chưa mua
    AND Email IS NOT NULL                      -- Điều kiện 3: Loại bỏ email trống
    AND Status != 'Locked';                    -- Điều kiện 4: Loại bỏ tài khoản khóa


-- BƯỚC 3: KIỂM TRA KẾT QUẢ
-- Kết quả trả ra chỉ bao gồm khách hàng 'Nguyễn Văn A'