USE db_lab;

-- City di Customers memiliki DEFAULT 'Unknown' (lihat 03_create_table).
-- Contoh: saat tidak menyertakan kolom City, MySQL mengisi 'Unknown' otomatis.
INSERT INTO Customers (CustomerName, Email) VALUES ('Default Demo','d@ex.com'); -- City -> 'Unknown'
