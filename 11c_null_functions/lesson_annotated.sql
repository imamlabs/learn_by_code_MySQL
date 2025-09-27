-- Fungsi terkait NULL: IFNULL(expr, alt), COALESCE(a,b,...) , NULLIF(a,b)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- IFNULL: ganti NULL menjadi nilai lain  -- komentar asli
SELECT CustomerName, IFNULL(City,'(Unknown)') AS CityShown FROM Customers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- COALESCE: pilih nilai pertama yang tidak NULL  -- komentar asli
SELECT COALESCE(Address, City, Country, '(no info)') AS best_address_hint FROM Customers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- NULLIF: kembalikan NULL jika dua nilai sama (bisa dipakai hindari divide by zero)  -- komentar asli
SELECT NULLIF(Price, 0) AS price_or_null FROM Products;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
