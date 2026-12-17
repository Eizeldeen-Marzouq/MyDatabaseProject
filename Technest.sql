create schema technest

use technest

create table Customers(
Customer_id int auto_increment primary key,
First_name varchar(50) not null,
Last_name varchar(50) not null,
Email varchar(100) unique not null,
Phone_number varchar(20),
Country varchar(50),
Registration_date date
);

create table Suppliers(
Supplier_id int auto_increment primary key,
Company_name varchar(100) not null,
Contact_person varchar(50) not null,
Email varchar(100) not null,
Phone_number varchar(20) not null,
Country varchar(20) not null
);

create table Products(
Product_id int auto_increment primary key,
Product_name varchar(50) not null,
Category varchar(50),
Description varchar(250),
Price decimal(10,2) not null,
Stock_quantity int default 0,
Supplier_id int,
foreign key (Supplier_id) references Suppliers(Supplier_id)
);

create table Orders(
Order_id int auto_increment primary key,
Customer_id int not null,
order_date date not null,
Total_amount decimal(10,2) not null,
order_status varchar(50) not null default'pending',
foreign key (Customer_id) references Customers(Customer_id)
);

create table Order_items(
Order_item_id int auto_increment primary key,
Order_id int not null,
Product_id int not null,
Quantity int not null,
Unit_price int not null,
foreign key (Order_id) references Orders(Order_id),
foreign key (Product_id) references Products(Product_id)
);

create table Payments(
Payment_id int auto_increment primary key,
Order_id int not null,
Payment_date date,
Payment_method varchar(50) not null,
Payment_amount decimal(10,2) not null,
Payment_status varchar(30) not null default'Pending',
foreign key (Order_id) references Orders(Order_id)
);

show tables;

insert into Customers 
(First_name, Last_name, Email, Phone_number, Country, Registration_date)
values
('Sarah', 'Mohammed', 'sarahmohd187@gmail.com', '012345678', 'Germany', '2026-10-1'),
('Misaab', 'Badr', 'mussgamer@gmail.com', '012534658', 'Sudan', '2026-4-18'),
('Ezzat', 'Refaei', 'ezzobasha@gmail.com', '012389473', 'Congo', '2025-9-2'),
('Gima', 'Marzouq', 'gimaezz@gmail.com', '012389392', 'Germany', '2026-10-3'),
('Abood', 'Osloob', 'tuna@gmail.com', '014321394', 'Syria', '2026-3-9'),
('Moataz', 'Mardini', 'Twoman@gmail.com', '013245781', 'United states', '2021-5-19'),
('Marie', 'Antoannie', 'Marie@gmail.com', '0129346281', 'United states', '2024-1-23'),
('Osman', 'Phoels', 'gamer@gmail.com', '014328472', 'United kingdom', '2023-1-27'),
('Mohammed', 'Aldubhani', 'marvel@yahoo.com', '012652438', 'Australia', '2022-2-10'),
('Sehail', 'Hameed', 'susu@gmail.com', '012678123', 'Pakistan', '2021-9-18');

select * from Customers;

insert into Suppliers
(Company_name, Contact_person, Email, Phone_number, Country)
values
('TechWorld', 'Hamed Phoels', 'Hamed@techworld.com', '01367421', 'Germany'),
('Global Electronics', 'Mokagera Refaei', 'Mokagera@globalelectronics.com', '026371823', 'UAE'),
('Smart Devices Ltd', 'Ahmed Bees', 'Ahmed@smartdevices.com', '029371739', 'Egypt'),
('Digital Solutions', 'Florian Wirtz', 'Flo@digitalsolutions.com', '028391931', 'Germany'),
('Future Tech', 'James Miller', 'james@futuretech.com', '012472931', 'UAE'),
('Elite Computing', 'Michael Johnson', 'michael@elitecomputing.com', '012482911', 'Germany'),
('NextGen Electronics', 'Ahmed Mansour', 'ahmed@nextgenelectronics.com', '019372831', 'UAE'),
('Prime Hardware', 'Daniel White', 'daniel@primehardware.com', '019389371', 'Egypt'),
('TechSource', 'Robert Taylor', 'robert@techsource.com', '019384721', 'Germany'),
('Advanced Gadgets', 'Omar Ibrahim', 'omar@advancedgadgets.com', '019378173', 'UAE');

select * from Suppliers;

insert into Products
(Product_name, Description, Price, Stock_quantity, Category, Supplier_id)
values
('iPhone 16 Pro', 'Apple flagship smartphone', 1099.99, 25, 'Smartphones', 1),
('Samsung Galaxy S25 Ultra', 'Samsung flagship Android smartphone', 1299.99, 20, 'Smartphones', 2),
('Google Pixel 9 Pro', 'Google premium smartphone', 999.99, 15, 'Smartphones', 3),
('MacBook Air M3', 'Apple laptop powered by M3 chip', 1199.99, 12, 'Laptops', 4),
('Dell XPS 15', 'Dell premium performance laptop', 1499.99, 10, 'Laptops', 5),
('iPad Pro', 'Apple professional tablet', 999.99, 18, 'Tablets', 6),
('Samsung Galaxy Tab S10', 'Samsung premium Android tablet', 749.99, 14, 'Tablets', 7),
('Xbox Series X', 'Microsoft home gaming console', 499.99, 15, 'Gaming', 1),
('Apple AirPods Pro 2', 'Apple wireless noise cancelling earbuds', 249.99, 35, 'Headphones', 9),
('PlayStation 5 Slim', 'Sony home gaming console', 499.99, 20, 'Gaming', 10);

select * from Products;

insert into Orders
(Customer_id, Order_date, Total_amount, Order_status)
values
(1, '2026-03-01', 1099.99, 'Delivered'),
(2, '2026-03-03', 1299.99, 'Delivered'),
(3, '2026-03-05', 999.99, 'Shipped'),
(4, '2026-03-07', 1199.99, 'Processing'),
(5, '2026-03-09', 499.99, 'Delivered'),
(6, '2026-03-11', 749.99, 'Shipped'),
(7, '2026-03-13', 299.99, 'Processing'),
(8, '2026-03-15', 349.99, 'Delivered'),
(9, '2026-03-17', 159.99, 'Pending'),
(10, '2026-03-19', 679.99, 'Pending');

select * from orders;

insert into Order_Items
(Order_id, Product_id, Quantity, Unit_price)
values
(1, 1, 1, 1099.99),
(2, 2, 1, 1299.99),
(3, 3, 1, 999.99),
(4, 4, 1, 1199.99),
(5, 5, 1, 1499.99);

insert into Order_Items
(Order_id, Product_id, Quantity, Unit_price)
values
(6, 6, 1, 999.99),
(7, 7, 1, 749.99),
(8, 8, 1, 499.99),
(9, 9, 1, 249.99),
(10, 10, 1, 499.99);

update Orders SET Total_amount = 1499.99 WHERE Order_id = 5;

update Orders SET Total_amount = 999.99 WHERE Order_id = 6;

update Orders SET Total_amount = 749.99 WHERE Order_id = 7;

update Orders set Total_amount = 499.99 WHERE Order_id = 8;

update Orders SET Total_amount = 249.99 WHERE Order_id = 9;

update Orders SET Total_amount = 499.99 WHERE Order_id = 10;

insert into Payments
(Order_id, Payment_date, Payment_method, Payment_amount, Payment_status)
values
(1, '2026-03-01', 'Credit Card', 1099.99, 'Paid'),
(2, '2026-03-03', 'PayPal', 1299.99, 'Paid'),
(3, '2026-03-05', 'Credit Card', 999.99, 'Paid'),
(4, '2026-03-07', 'Bank Transfer', 1199.99, 'Pending'),
(5, '2026-03-09', 'PayPal', 1499.99, 'Paid'),
(6, '2026-03-11', 'Credit Card', 999.99, 'Paid'),
(7, '2026-03-13', 'PayPal', 749.99, 'Pending'),
(8, '2026-03-15', 'Credit Card', 499.99, 'Paid'),
(9, '2026-03-17', 'Bank Transfer', 249.99, 'Pending'),
(10, '2026-03-19', 'PayPal', 499.99, 'Paid');

select * from Customers;

select * from customers
where Country = 'Germany';

select * from Products
where Category = 'Smartphones';

select count(*) as Total_orders
from Orders;

select SUM(total_amount) AS total_sales
from Orders;

select AVG(price) AS average_price
from Products;

select
MIN(price) AS cheapest_product,
MAX(price) AS most_expensive_product
from Products;

select category, COUNT(*) AS total_products
from Products
group by category;

select category, COUNT(*) AS total_products
from Products
group by category
having count(*) > 1;

select Customers.first_name, Customers.last_name, Orders.order_id, Orders.total_amount
from Customers
inner join Orders
on Customers.customer_id = Orders.customer_id;

select Customers.first_name, Customers.last_name, Orders.order_id, Orders.total_amount
from Customers
left join Orders
on Customers.customer_id = Orders.customer_id;

update Customers
set country = 'Egypt'
where Customer_id = 1;

select * from Customers;

insert into Customers
(First_name, Last_name, Email, Phone_number, Country, Registration_date)
values
('Test', 'Customer', 'test@example.com', '0000000000', 'Germany', '2026-12-09');

delete from Customers
where Customer_id = 11;

select * from Customers;