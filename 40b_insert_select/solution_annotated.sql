DROP TABLE IF EXISTS EU_Customers;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE EU_Customers LIKE Customers;  -- membuat tabel 'eu_customers' dan mendefinisikan kolom/constraint di bawahnya
INSERT INTO EU_Customers SELECT * FROM Customers WHERE Country IN ('Germany','UK','Sweden','France');  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
SELECT COUNT(*) FROM EU_Customers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
