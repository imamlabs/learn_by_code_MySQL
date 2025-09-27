-- a  -- komentar asli
SELECT CustomerName, Country, City  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers  -- sumber data: tabel/view berasal dari klausa FROM
WHERE (Country IN ('Germany','France')) AND City IS NOT NULL;  -- memfilter baris berdasarkan kondisi

-- b  -- komentar asli
SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE NOT (Price < 15) AND NOT (Price > 25);  -- memfilter baris berdasarkan kondisi
