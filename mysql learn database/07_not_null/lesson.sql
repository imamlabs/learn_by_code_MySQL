USE db_lab;

-- Kolom CustomerName sudah NOT NULL (lihat 03_create_table).
-- Contoh: percobaan insert NULL akan gagal.
INSERT INTO Customers (CustomerName, Email, City) VALUES (NULL, 'x@example.com', 'Berlin');  -- akan error karena NOT NULL
