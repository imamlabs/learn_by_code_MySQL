ALTER TABLE Customers MODIFY COLUMN Email VARCHAR(120) NOT NULL UNIQUE;
INSERT INTO Customers (CustomerName, Email) VALUES ('Test NN', NULL); -- akan error
