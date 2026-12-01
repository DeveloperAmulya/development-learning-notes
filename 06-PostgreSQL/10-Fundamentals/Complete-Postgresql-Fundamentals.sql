--No.	Practical Assignment	Concepts
--1	Retrieve all customer records	SELECT
Select * from customers;
select count(*) from customers;
--2	Display customer name, email, and city	SELECT columns

select first_name, email, city from customers;
--3	Find customers from Hyderabad	WHERE

select * from customers where city = 'Hyderabad';
--4	Find products priced above ₹10,000	WHERE
select * from products;
select * from products where price > 10000;

--5	Find products with stock greater than 50	WHERE

select * from products where stock_quantity>50;
--6	Find orders with Pending or Processing status	IN
select * from orders;

select * from orders where order_status in('Pending', 'Processing');

--7	Find products priced between ₹1,000 and ₹10,000	BETWEEN
select * from products where price BETWEEN 1000 AND 10000 ;

--8	Find customer names starting with A	LIKE
select * from customers where first_name like 'C%';

--9	Update one product's price	UPDATE

--10	Update multiple product columns	UPDATE

--11	Retrieve unique customer cities	DISTINCT
Select distinct city from customers;
--12	Retrieve the 10 most expensive products	ORDER BY, LIMIT
--13	Retrieve the 10 cheapest products	ORDER BY, LIMIT
--14	Retrieve the second page of customers	LIMIT, OFFSET
--15	Add a new column to a practice table	ALTER TABLE