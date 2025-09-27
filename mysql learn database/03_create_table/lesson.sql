USE db_lab;                                                   -- Pastikan memakai DB yang benar

-- Membuat tabel Customers dengan beberapa tipe data dan constraint dasar
DROP TABLE IF EXISTS Customers;                               -- Hapus jika sebelumnya ada
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,                  -- PK bertambah otomatis
  CustomerName VARCHAR(100) NOT NULL,                         -- Wajib diisi
  Email VARCHAR(120) UNIQUE,                                  -- Nilai tidak boleh duplikat
  City VARCHAR(50) DEFAULT 'Unknown',                         -- Nilai default jika tidak diisi
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP               -- Timestamp pembuatan otomatis
);

-- Membuat tabel Orders dengan FK ke Customers
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY AUTO_INCREMENT,                     -- PK untuk Orders
  CustomerID INT NOT NULL,                                    -- FK ke Customers
  OrderDate DATE NOT NULL,                                    -- Tanggal pesanan
  Amount DECIMAL(10,2) CHECK (Amount >= 0),                   -- CHECK (MySQL 8+) nilai tidak negatif
  CONSTRAINT fk_orders_customer                               -- Nama constraint FK eksplisit
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) -- Pastikan CustomerID valid
);
