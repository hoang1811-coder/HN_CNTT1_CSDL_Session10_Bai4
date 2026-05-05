CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT DEFAULT 0,

    INDEX idx_drug_name (Drug_Name),
    INDEX idx_expiry_date (Expiry_Date)
);
-- Chiến lược Index:
-- Ưu tiên tạo Composite Index (Drug_Name, Expiry_Date) khi truy vấn thường đi kèm cả hai điều kiện. 
-- Cách này giúp hệ quản trị lọc dữ liệu ngay trên index, giảm truy cập bảng và hiệu quả hơn so với dùng nhiều index riêng lẻ.