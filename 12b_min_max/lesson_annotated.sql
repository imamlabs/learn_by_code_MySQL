-- MIN and MAX aggregates  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

SELECT MIN(Price) AS cheapest, MAX(Price) AS priciest FROM Products;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- Per kategori  -- komentar asli
SELECT c.CategoryName, MIN(p.Price) AS min_price, MAX(p.Price) AS max_price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products p JOIN Categories c ON c.CategoryID = p.CategoryID  -- sumber data: tabel/view berasal dari klausa FROM
GROUP BY c.CategoryName;  -- mengelompokkan baris untuk agregasi (COUNT/SUM/AVG/dst.)
