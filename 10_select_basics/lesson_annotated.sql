-- SELECT Basics — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Ambil semua kolom dari Customers  -- komentar asli
SELECT * FROM Customers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- Ambil kolom tertentu + alias  -- komentar asli
SELECT CustomerID AS id, CustomerName AS name, City  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers;  -- sumber data: tabel/view berasal dari klausa FROM

-- WHERE: filter baris  -- komentar asli
SELECT * FROM Customers WHERE Country = 'UK';  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- ORDER BY: urutkan  -- komentar asli
SELECT CustomerName, Country FROM Customers ORDER BY Country, CustomerName;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- LIMIT: batasi jumlah hasil (MySQL: LIMIT [offset,] count)  -- komentar asli
SELECT CustomerName FROM Customers ORDER BY CustomerName LIMIT 3;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
