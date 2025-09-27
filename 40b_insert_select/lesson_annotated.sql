-- INSERT ... SELECT menyalin hasil query ke tabel lain  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

DROP TABLE IF EXISTS CheapProducts;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE CheapProducts LIKE Products;  -- buat tabel dengan struktur sama  membuat tabel 'cheapproducts' dan mendefinisikan kolom/constraint di bawahnya
-- Sisipkan semua produk dengan harga <= 15 dari Products ke CheapProducts  -- komentar asli
INSERT INTO CheapProducts (ProductID, ProductName, SupplierID, CategoryID, PackageUnit, Price)  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
SELECT ProductID, ProductName, SupplierID, CategoryID, PackageUnit, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products WHERE Price <= 15;  -- sumber data: tabel/view berasal dari klausa FROM

SELECT COUNT(*) AS rows_inserted FROM CheapProducts;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
