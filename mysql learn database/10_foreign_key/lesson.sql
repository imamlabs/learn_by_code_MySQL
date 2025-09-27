USE db_lab;

-- Orders.CustomerID adalah FK ke Customers.CustomerID.
-- Coba insert Order dengan CustomerID yang tidak ada → akan gagal.
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES (9999, CURRENT_DATE(), 100.00); -- error FK
