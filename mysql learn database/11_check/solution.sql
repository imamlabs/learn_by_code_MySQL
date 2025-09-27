ALTER TABLE Customers
  ADD CONSTRAINT chk_city_len CHECK (LENGTH(City) <= 80);
