-- Subqueries (IN, EXISTS, scalar) — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- a  -- komentar asli
SELECT ProductName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE CategoryID IN (  -- memfilter baris berdasarkan kondisi
  SELECT CategoryID FROM Products GROUP BY CategoryID HAVING COUNT(*) > 1  -- mengambil data (daftar kolom/ekspresi yang dipilih)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- b  -- komentar asli
SELECT CustomerID, CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE CustomerID IN (  -- memfilter baris berdasarkan kondisi
  SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING COUNT(*) >= 2  -- mengambil data (daftar kolom/ekspresi yang dipilih)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
