create database ShopManager;
use ShopManager;

create table category (
	category_id int primary key auto_increment,
    category_name varchar(100) not null  unique
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(100) not null unique,
    price decimal(10,2) check (price > 0) not null,
	stock int check(stock >= 0) not null ,
    category_id int not null,
    foreign key (category_id) references category (category_id)
);
SET SQL_SAFE_UPDATES = 0;

INSERT into category (category_name)
value ('Điện tử'),
	('Thời trang')
;
insert into products (product_name,price,stock,category_id)
values 
('iPhone 15',25000000,10,1),
('Samsung S23',20000000,5,1),
('Áo sơ mi nam',500000,50,2),
('Giày thể thao',1200000,20,2);

UPDATE products 
set price = 26000000
where product_name = 'Samsung S23';
UPDATE products 
set stock = stock + 10
where category_id = 1;

delete from products 
where product_id = 4;

delete from products 
where price < 1000000;

select product_id , product_name , price ,stock , category_id
from products;

select product_id , product_name , price ,stock, category_id
from products
where stock > 15;

select product_id , product_name , price ,stock, category_id 
from products 
where price > 1000000 and price < 25000000;

select  product_id , product_name , price ,stock, category_id 
from products 
where product_name <> 'iPhone 15' and stock > 0 ;

select  product_id , product_name , price ,stock, category_id 
from products 
where category_id <> 1 and price > 500000 ;