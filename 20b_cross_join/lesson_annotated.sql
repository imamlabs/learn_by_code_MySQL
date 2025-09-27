-- CROSS JOIN menghasilkan semua kombinasi baris (perkalian kartesius)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Contoh: ambil 3 shipper pertama dan 3 produk pertama → semua kombinasi 3x3  -- komentar asli
SELECT s.ShipperName, p.ProductName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM (SELECT * FROM Shippers ORDER BY ShipperID LIMIT 3) s  -- sumber data: tabel/view berasal dari klausa FROM
CROSS JOIN (SELECT * FROM Products ORDER BY ProductID LIMIT 3) p  -- sumber data: tabel/view berasal dari klausa FROM
ORDER BY s.ShipperName, p.ProductName;  -- mengurutkan hasil (ASC/DESC)
