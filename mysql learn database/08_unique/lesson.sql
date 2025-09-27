USE db_lab;

-- Kolom Email bertanda UNIQUE: duplikat tidak diperbolehkan.
INSERT INTO Customers (CustomerName, Email) VALUES ('A','unique@example.com'); -- ok
INSERT INTO Customers (CustomerName, Email) VALUES ('B','unique@example.com'); -- error: duplicate key
