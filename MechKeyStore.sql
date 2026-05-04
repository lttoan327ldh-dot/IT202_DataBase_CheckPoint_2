DROP DATABASE MechKeyStore;
CREATE DATABASE MechKeyStore;
USE MechKeyStore;

DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Customer;

DROP TABLE IF EXISTS Order_Detail; -- Yêu cầu xóa bảng ở Phần 2 mục 5
DROP TABLE IF EXISTS Orders;		 

CREATE TABLE Product(
id_product INT PRIMARY KEY AUTO_INCREMENT,
name_product VARCHAR(255) NOT NULL,
name_brand VARCHAR(255) NOT NULL,
price_product DECIMAL(10,2) NOT NULl CHECK( price_product > 0 ),
stock INT NOT NULL CHECK( stock > 0 )
);

CREATE TABLE Customer(
id_customer INT PRIMARY KEY AUTO_INCREMENT,
name_customer VARCHAR(255) NOT NULL,
email_customer VARCHAR(255) NOT NULL,
phone_customer VARCHAR(15) NOT NULL,
address_customer VARCHAR(255) NOT NULL
);

CREATE TABLE Orders(
id_order INT PRIMARY KEY AUTO_INCREMENT,
date_order DATE ,
total_price DECIMAL(10,2) NOT NULL,
id_customer INT ,
FOREIGN KEY (id_customer) REFERENCES Customer(id_customer) ON DELETE CASCADE 
);

CREATE TABLE Order_Detail(
id_order INT,
id_product INT,
number_orders INT NOT NULL CHECK ( number_orders > 0 ),
price_current DECIMAL(10,2) NOT NULl CHECK( price_current > 0 ),
PRIMARY KEY (id_order,id_product),
FOREIGN KEY (id_product) REFERENCES Product(id_product) ON DELETE CASCADE,
FOREIGN KEY (id_order) REFERENCES Orders(id_order) ON DELETE CASCADE
);

ALTER TABLE Product ADD COLUMN category VARCHAR(255);
ALTER TABLE Product RENAME COLUMN name_brand to brand_name;

INSERT INTO Product(name_product,brand_name,price_product,stock)
VALUES
('San Pham 1','Aula',1500000,9),
('San Pham 2','Hang San Xuat 2',20000,20),
('San Pham 3','Hang San Xuat 3',30000,30),
('San Pham 4','Hang San Xuat 4',40000,40),
('San Pham 5','Hang San Xuat 5',50000,50);

INSERT INTO Customer(name_customer,email_customer,phone_customer,address_customer)
VALUES
('Khach hang 1','email1@gmail.com','0900000001','Dia Chi 1'),
('Khach hang 2','email2@gmail.com','0900000002','Dia Chi 2'),
('Khach hang 3','email3@gmail.com','0900000003','Dia Chi 3'),
('Khach hang 4','email4@gmail.com','0900000004','Dia Chi 4'),
('Khach hang 5','email5@gmail.com','0900000005','');

INSERT INTO Orders(date_order,total_price,id_customer)
VALUES
('2026-05-01',2000000,1),
('2026-05-02',3500000,2),
('2026-04-03',150000,3),
('2026-05-04',6000000,4),
('2026-05-05',2500000,5);

INSERT INTO Order_Detail(id_order,id_product,number_orders,price_current)
VALUES
(1,1,2,10000),
(1,2,1,20000),
(2,3,3,30000),
(3,4,1,40000),
(4,5,5,50000);

UPDATE Product SET price_product = price_product * 1.1 WHERE brand_name = 'Aula';

DELETE FROM Customer WHERE address_customer = '';


SELECT * FROM Product WHERE price_product BETWEEN 1000000 AND 3000000;

SELECT * FROM Orders WHERE MONTH(date_order) = 4 AND YEAR(date_order) = 2026;

SELECT * FROM Product WHERE name_product LIKE 'Aula';

SELECT id_customer, total_price FROM Orders WHERE total_price > 5000000;

SELECT * FROM Product WHERE stock < 10;


