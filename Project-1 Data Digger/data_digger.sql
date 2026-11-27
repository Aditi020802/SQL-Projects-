create database Data_digger;
use Data_digger;

create table customers(
customer_id int primary key,
name varchar(30),
email varchar(30),
address varchar(30)
);

insert into customers(customer_id, name, email, address) values
(1, "aditi", "aditi@gmail.com", "gandhinagar"),
(2, "unnati", "unnati@gmail.com", "gandhinagar"),
(3, "dhvani", "dhvani@gmail.com", "ahmedabad"),
(4, "jigna", "jigna@gmail.com", "pune"),
(5, "khushi", "khushi@gmail.com", "porbandar");

select * from customers;

update customers set address="banglore" where customer_id=2;

delete from customers where customer_id=4;

select * from customers where name="aditi";

create table orders
(order_id int primary key,
customer_id int,
order_date date,
total_amount decimal(10,2),
foreign key(customer_id)
references customers(customer_id));

insert into orders values
(11 , 1, "2026-11-11", 1500),
(12 , 2, "2026-11-12", 1800),
(13 , 3, "2026-11-13", 2300),
(14 , 5, "2026-10-19", 1700),
(15 , 1, "2026-11-02", 1200);

select * from orders;

select * from orders where customer_id=1;

update orders set total_amount=2500 where order_id=14;

delete from orders where order_id=12;

select * from orders where order_date >= "2026-10-28" and order_date <= "2026-11-27";


select max(total_amount) as highest_amount, min(total_amount) as lowest_amount, avg(total_amount) as average_amount from orders;


create table products(
product_id int primary key,
product_name varchar(30),
price decimal(10,3),
stock int);

insert into products values
(101,"TV",10000,11),
(102,"fridge",15000,9),
(103,"AC",20000,5),
(104,"cable",350, 8),
(105,"fan", 3500, 3);

select * from products;
											   
select * from products order by price desc;

update products set price = 25000 where product_id=101;

delete from products where stock=0;

select * from products where price between 500 and 25000;

select max(price) as most_expensive, min(price) as cheapest from products;

create table orderdetails (
    orderdetail_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    subtotal decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into orderdetails(orderdetail_id, order_id, product_id, quantity, subtotal) VALUES
(111, 11, 101, 1, 70000),
(222, 13, 102, 2, 50000),
(333, 14, 103, 3, 4500),
(444, 15, 104, 2, 1400),
(555, 11, 105, 1, 12000);

select * from orderdetails;

select * from orderdetails where order_id = 11;

select sum(subtotal) as total_revenue from orderdetails;

select product_id, sum(quantity) as total_quantity from orderdetails group by product_id
order by total_quantity desc limit 3;

select count(order_id) as times_sold from orderdetails where product_id = 1;











