-- Untuk mengubah FK, harus drop lalu add lagi dengan aksi CASCADE.
ALTER TABLE Orders DROP FOREIGN KEY fk_orders_customer;
ALTER TABLE Orders
  ADD CONSTRAINT fk_orders_customer
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
  ON DELETE CASCADE;
