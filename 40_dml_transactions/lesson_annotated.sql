-- INSERT / UPDATE / DELETE + Transactions — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- INSERT contoh (single & multi-rows)  -- komentar asli
INSERT INTO Customers (CustomerName, Country) VALUES ('Test A','USA'), ('Test B','USA');  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)

-- UPDATE dengan WHERE  -- komentar asli
UPDATE Customers SET City='Portland' WHERE CustomerName='Test A';  -- memfilter baris berdasarkan kondisi

-- DELETE dengan WHERE  -- komentar asli
DELETE FROM Customers WHERE CustomerName='Test B';  -- sumber data: tabel/view berasal dari klausa FROM

-- TRANSACTION: aktifkan dan rollback/commit  -- komentar asli
START TRANSACTION;  -- memulai transaksi; perubahan belum permanen sebelum COMMIT
  INSERT INTO Orders (CustomerID, Employee, OrderDate, ShipperID)  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
  VALUES (1,'Nancy Davolio', CURRENT_DATE(), 1);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  -- Jika ada kesalahan, bisa ROLLBACK;  -- komentar asli
COMMIT;  -- menetapkan perubahan transaksi secara permanen
