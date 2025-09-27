-- INNER/LEFT/RIGHT JOIN — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- a  -- komentar asli
SELECT od.OrderID, p.ProductName, od.Quantity  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM OrderDetails od  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Products p   ON p.ProductID = od.ProductID  -- JOIN antar tabel
ORDER BY od.OrderID;  -- mengurutkan hasil (ASC/DESC)

-- b (LEFT JOIN dan cek null)  -- komentar asli
SELECT c.CustomerID, c.CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers c  -- sumber data: tabel/view berasal dari klausa FROM
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID  -- LEFT JOIN: semua baris kiri + yang cocok kanan
WHERE o.OrderID IS NULL;  -- memfilter baris berdasarkan kondisi
