-- Insert data contoh secukupnya supaya query terasa nyata  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
('Alfreds Futterkiste','Maria Anders','Obere Str. 57','Berlin','12209','Germany'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Ana Trujillo Emparedados y helados','Ana Trujillo','Avda. de la Constitución 2222','México D.F.', '05021','Mexico'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Around the Horn','Thomas Hardy','120 Hanover Sq.','London','WA1 1DP','UK'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Berglunds snabbköp','Christina Berglund','Berguvsvägen 8','Luleå','S-958 22','Sweden'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Bon app','Laurence Lebihan','12, rue des Bouchers','Marseille','13008','France');  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO Suppliers (SupplierName, City, Country) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
('Exotic Liquids','London','UK'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('New Orleans Cajun','New Orleans','USA'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Grandma Kelly''s','Ann Arbor','USA');  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO Categories (CategoryName, Description) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
('Beverages','Soft drinks, coffees, teas, beers'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Condiments','Sweet and savory sauces'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Confections','Desserts, candies, sweet breads');  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO Products (ProductName, SupplierID, CategoryID, Unit, Price) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
('Chai',1,1,'10 boxes x 20 bags',18.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Chang',1,1,'24 - 12 oz bottles',19.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Aniseed Syrup',1,2,'12 - 550 ml bottles',10.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Chef Anton''s Cajun Seasoning',2,2,'48 - 6 oz jars',22.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Grandma''s Boysenberry Spread',3,2,'12 - 8 oz jars',25.00);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO Shippers (ShipperName, Phone) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
('Speedy Express','(503) 555-9831'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('United Package','(503) 555-3199'),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
('Federal Shipping','(503) 555-9931');  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO Orders (CustomerID, Employee, OrderDate, ShipperID) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
(1,'Nancy Davolio','2024-01-05',1),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(2,'Andrew Fuller','2024-02-10',2),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(3,'Janet Leverling','2024-02-15',2),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(4,'Margaret Peacock','2024-03-01',3);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Discount) VALUES  -- menyisipkan baris data baru ke dalam tabel (single/multi‑rows)
(1,1,10,0),(1,3,5,5.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(2,2,3,0),(2,4,2,10.00),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(3,1,1,0),(3,5,4,0),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
(4,3,8,2.50);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
