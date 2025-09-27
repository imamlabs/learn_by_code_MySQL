-- WHERE Operators, LIKE, IN, BETWEEN, IS NULL — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- a  -- komentar asli
SELECT ProductName, Price FROM Products WHERE Price NOT BETWEEN 18 AND 22;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- b  -- komentar asli
SELECT CustomerName, City FROM Customers WHERE City LIKE '%on%';  -- mengambil data (daftar kolom/ekspresi yang dipilih)
