-- INNER/LEFT/RIGHT JOIN — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- INNER JOIN Customers → Orders (hanya yang cocok)  -- komentar asli
SELECT o.OrderID, c.CustomerName, o.OrderDate  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Orders o  -- sumber data: tabel/view berasal dari klausa FROM
INNER JOIN Customers c ON c.CustomerID = o.CustomerID  -- INNER JOIN: hanya baris yang cocok
ORDER BY o.OrderID;  -- mengurutkan hasil (ASC/DESC)

-- LEFT JOIN (semua pelanggan, meski belum pernah order)  -- komentar asli
SELECT c.CustomerName, o.OrderID  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers c  -- sumber data: tabel/view berasal dari klausa FROM
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID  -- LEFT JOIN: semua baris kiri + yang cocok kanan
ORDER BY c.CustomerID;  -- mengurutkan hasil (ASC/DESC)

-- RIGHT JOIN (semua orders ditampilkan; setara LEFT dengan urutan dibalik)  -- komentar asli
SELECT o.OrderID, c.CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Orders o  -- sumber data: tabel/view berasal dari klausa FROM
RIGHT JOIN Customers c ON c.CustomerID = o.CustomerID;  -- RIGHT JOIN: semua baris kanan + yang cocok kiri
