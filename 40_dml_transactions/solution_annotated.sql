-- INSERT / UPDATE / DELETE + Transactions — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

START TRANSACTION;  -- memulai transaksi; perubahan belum permanen sebelum COMMIT
  INSERT INTO Orders (CustomerID, Employee, OrderDate, ShipperID)  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
  VALUES (2,'Andrew Fuller', CURRENT_DATE(), 2);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  SET @newOrder := LAST_INSERT_ID();  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Discount)  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
  VALUES (@newOrder, 1, 2, 0), (@newOrder, 3, 1, 5.00);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
COMMIT;  -- menetapkan perubahan transaksi secara permanen
