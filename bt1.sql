create database Managershop;

use Managershop;

create table Category(
categoryId int auto_increment primary key,
categoryName char(50) not null
);

create table Products(
product_id int auto_increment primary key,
product_name varchar(50),
price decimal(10,2),
stock int,
categoryId int
);

alter table Category
add Electronic varchar(40),
add Fashion varchar(40);

insert into Products(product_name,price,stock,categoryId) values
('iPhone 15',25000000,10,1),
('Samsung S23',20000000,5,1),
('Áo sơ mi nam',500000,50,2),
('Giày thể thao',1200000,20,2);

update Products
set price = price + 1000000
where product_name ='iPhone 15';

update Products
set stock = stock+10
where Electronic;

delete from Products
where product_id =4;

delete from Products
where price<1000000;

select * from Products
where stock >15 ;

select * from Products
where price between 10000000 and 25000000;

select * from Products
where product_name <> 'Iphone 15' and stock >0;

select * from Products
where product_id =1 and price > 500000;