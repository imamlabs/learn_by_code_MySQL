-- LIKE wildcards: % (apa saja), _ (satu karakter), [] tidak didukung di MySQL (pakai REGEXP)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini
SELECT CustomerName FROM Customers WHERE CustomerName LIKE 'B%';  -- diawali B  mengambil data (daftar kolom/ekspresi yang dipilih)
SELECT CustomerName FROM Customers WHERE CustomerName LIKE '%er%'; -- mengandung 'er'  mengambil data (daftar kolom/ekspresi yang dipilih)
SELECT CustomerName FROM Customers WHERE CustomerName LIKE '_a%';  -- huruf kedua 'a'  mengambil data (daftar kolom/ekspresi yang dipilih)
-- Alternatif REGEXP (advanced): nama yang berakhir 'y' atau 'n'  -- komentar asli
SELECT CustomerName FROM Customers WHERE CustomerName REGEXP '(y|n)$';  -- mengambil data (daftar kolom/ekspresi yang dipilih)
