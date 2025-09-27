-- WHERE Operators, LIKE, IN, BETWEEN, IS NULL — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- LIKE dan wildcard  -- komentar asli
SELECT CustomerName FROM Customers WHERE CustomerName LIKE 'B%'; -- diawali B  mengambil data (daftar kolom/ekspresi yang dipilih)
SELECT CustomerName FROM Customers WHERE CustomerName LIKE '%app%'; -- mengandung 'app'  mengambil data (daftar kolom/ekspresi yang dipilih)

-- IN  -- komentar asli
SELECT CustomerName, Country FROM Customers WHERE Country IN ('Germany','France');  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- BETWEEN  -- komentar asli
SELECT ProductName, Price FROM Products WHERE Price BETWEEN 18 AND 22;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- IS NULL (contoh: tidak ada pada data ini, jadi tambahkan 1 baris null)  -- komentar asli
INSERT INTO Customers (CustomerName) VALUES ('No Address Inc'); -- alamat null  menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
SELECT CustomerName, Address FROM Customers WHERE Address IS NULL;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
