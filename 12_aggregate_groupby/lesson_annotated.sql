-- Aggregate, GROUP BY, HAVING — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- SUM/AVG/COUNT  -- komentar asli
SELECT COUNT(*) AS products, AVG(Price) AS avg_price FROM Products;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- GROUP BY kategori  -- komentar asli
SELECT c.CategoryName, COUNT(*) AS total_products, AVG(p.Price) AS avg_price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products p  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Categories c ON c.CategoryID = p.CategoryID  -- JOIN antar tabel
GROUP BY c.CategoryName  -- mengelompokkan baris untuk agregasi (COUNT/SUM/AVG/dst.)
HAVING COUNT(*) >= 1;  -- memfilter hasil setelah GROUP BY (berbasis agregat)
