USE db_lab;

-- AUTO_INCREMENT sudah pada PK Customers/Orders.
-- Kita bisa membaca nilai terakhir yang dihasilkan dengan LAST_INSERT_ID().
INSERT INTO Customers (CustomerName, Email, City) VALUES ('AI Sample','ai@example.com','Jakarta'); -- insert 1 baris
SELECT LAST_INSERT_ID() AS new_customer_id;                    -- Mengambil ID yang baru dibuat di sesi ini
