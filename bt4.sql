CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

CREATE TABLE Pharmacy_Inventory (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Drug_Name VARCHAR(100),
    Batch_No VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory
(Drug_Name, Batch_No, Expiry_Date, Quantity)
VALUES
('Paracetamol', 'B001', '2026-12-01', 100),
('Paracetamol', 'B002', '2025-08-15', 50),
('Amoxicillin', 'B003', '2025-05-20', 80);

-- 2 Index riêng lẻ
CREATE INDEX idx_drug
ON Pharmacy_Inventory(Drug_Name);

CREATE INDEX idx_expiry
ON Pharmacy_Inventory(Expiry_Date);

-- Kiểm tra truy vấn
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-08-15';

-- Composite Index
CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- Kiểm tra lại
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-08-15';

-- LIKE làm giảm hiệu quả Index
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%cetamol%';