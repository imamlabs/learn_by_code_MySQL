-- Logical Operators: AND, OR, NOT  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- AND: kedua kondisi harus true  -- komentar asli
SELECT CustomerName, Country  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Country='USA' AND City IS NOT NULL;  -- memfilter baris berdasarkan kondisi

-- OR: salah satu kondisi true  -- komentar asli
SELECT CustomerName, Country  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Country='USA' OR Country='UK';  -- memfilter baris berdasarkan kondisi

-- NOT: negasi kondisi  -- komentar asli
SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE NOT (Price >= 20);  -- memfilter baris berdasarkan kondisi
