-- SELECT Basics — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- a  -- komentar asli
SELECT CustomerName, City  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Country IN ('USA','UK')  -- memfilter baris berdasarkan kondisi
ORDER BY CustomerName ASC;  -- mengurutkan hasil (ASC/DESC)

-- b  -- komentar asli
SELECT * FROM Customers  -- mengambil data (daftar kolom/ekspresi yang dipilih)
ORDER BY CustomerID DESC  -- mengurutkan hasil (ASC/DESC)
LIMIT 2;  -- membatasi jumlah baris hasil (bisa dengan offset)
