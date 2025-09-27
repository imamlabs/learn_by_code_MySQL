-- Skema ringkas yang mirip dengan dataset W3Schools (Customers, Orders, dll.)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Tabel Customers  -- komentar asli
DROP TABLE IF EXISTS Customers;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Customers (  -- membuat tabel 'customers' dan mendefinisikan kolom/constraint di bawahnya
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,       -- kunci utama  menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  CustomerName VARCHAR(100) NOT NULL,              -- nama pelanggan  baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  ContactName  VARCHAR(100),                       -- orang kontak  baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Address VARCHAR(255),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  City VARCHAR(50),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  PostalCode VARCHAR(20),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Country VARCHAR(50)  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel Suppliers  -- komentar asli
DROP TABLE IF EXISTS Suppliers;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Suppliers (  -- membuat tabel 'suppliers' dan mendefinisikan kolom/constraint di bawahnya
  SupplierID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  SupplierName VARCHAR(100) NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  City VARCHAR(50),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Country VARCHAR(50)  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel Categories  -- komentar asli
DROP TABLE IF EXISTS Categories;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Categories (  -- membuat tabel 'categories' dan mendefinisikan kolom/constraint di bawahnya
  CategoryID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  CategoryName VARCHAR(50) NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Description TEXT  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel Products  -- komentar asli
DROP TABLE IF EXISTS Products;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Products (  -- membuat tabel 'products' dan mendefinisikan kolom/constraint di bawahnya
  ProductID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  ProductName VARCHAR(100) NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  SupplierID INT,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  CategoryID INT,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Unit VARCHAR(40),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Price DECIMAL(10,2) DEFAULT 0 CHECK (Price >= 0), -- contoh CHECK (MySQL 8+)  constraint CHECK (MySQL 8+) untuk memvalidasi nilai kolom
  FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),  -- mendefinisikan relasi ke tabel lain (integritas referensial)
  FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)  -- mendefinisikan relasi ke tabel lain (integritas referensial)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel Shippers  -- komentar asli
DROP TABLE IF EXISTS Shippers;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Shippers (  -- membuat tabel 'shippers' dan mendefinisikan kolom/constraint di bawahnya
  ShipperID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  ShipperName VARCHAR(100),  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Phone VARCHAR(30)  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel Orders  -- komentar asli
DROP TABLE IF EXISTS Orders;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE Orders (  -- membuat tabel 'orders' dan mendefinisikan kolom/constraint di bawahnya
  OrderID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  CustomerID INT NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Employee VARCHAR(100),                -- sederhanakan: nama karyawan saja  baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  OrderDate DATE,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  ShipperID INT,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),  -- mendefinisikan relasi ke tabel lain (integritas referensial)
  FOREIGN KEY (ShipperID) REFERENCES Shippers(ShipperID)  -- mendefinisikan relasi ke tabel lain (integritas referensial)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur

-- Tabel OrderDetails  -- komentar asli
DROP TABLE IF EXISTS OrderDetails;  -- menghapus tabel jika ada agar pembuatan ulang bersih
CREATE TABLE OrderDetails (  -- membuat tabel 'orderdetails' dan mendefinisikan kolom/constraint di bawahnya
  OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,  -- menandai kolom/kolom gabungan sebagai kunci utama (unik, not null)
  OrderID INT NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  ProductID INT NOT NULL,  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  Quantity INT NOT NULL DEFAULT 1 CHECK (Quantity > 0),  -- constraint CHECK (MySQL 8+) untuk memvalidasi nilai kolom
  Discount DECIMAL(5,2) NOT NULL DEFAULT 0,       -- diskon per item (% 0..100)  nilai default jika tidak diberikan saat INSERT
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),  -- mendefinisikan relasi ke tabel lain (integritas referensial)
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)  -- mendefinisikan relasi ke tabel lain (integritas referensial)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
