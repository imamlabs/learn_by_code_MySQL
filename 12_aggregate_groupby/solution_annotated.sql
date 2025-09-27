-- Aggregate, GROUP BY, HAVING — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- a  -- komentar asli
SELECT o.CustomerID, COUNT(*) AS total_orders  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Orders o  -- sumber data: tabel/view berasal dari klausa FROM
GROUP BY o.CustomerID;  -- mengelompokkan baris untuk agregasi (COUNT/SUM/AVG/dst.)

-- b  -- komentar asli
SELECT c.CategoryName, AVG(p.Price) AS avg_price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products p  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Categories c ON c.CategoryID = p.CategoryID  -- JOIN antar tabel
GROUP BY c.CategoryName  -- mengelompokkan baris untuk agregasi (COUNT/SUM/AVG/dst.)
HAVING AVG(p.Price) > 18;  -- memfilter hasil setelah GROUP BY (berbasis agregat)
