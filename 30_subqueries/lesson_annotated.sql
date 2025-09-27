-- Subqueries (IN, EXISTS, scalar) — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Subquery IN: customers yang memiliki orders  -- komentar asli
SELECT CustomerID, CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE CustomerID IN (SELECT CustomerID FROM Orders);  -- sumber data: tabel/view berasal dari klausa FROM

-- Scalar subquery: produk dengan harga > rata-rata semua produk  -- komentar asli
SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Price > (SELECT AVG(Price) FROM Products);  -- sumber data: tabel/view berasal dari klausa FROM

-- EXISTS: pelanggan dengan orders  -- komentar asli
SELECT c.CustomerID, c.CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers c  -- sumber data: tabel/view berasal dari klausa FROM
WHERE EXISTS (SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID);  -- sumber data: tabel/view berasal dari klausa FROM
