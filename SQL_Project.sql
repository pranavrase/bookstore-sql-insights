create database OnlineBookStore;
use OnlineBookStore;

# creating table for books
create table Books(
Book_ID int primary key,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_Year int,
Price numeric(10, 2),
Stock int
);

select * from Books;

#make table for customer
create table Customer(
	Customer_ID int primary key,
    Name varchar(100),
    Email varchar(100),
    Phone varchar(15),
    City varchar(50),
    Country varchar(150)
    );

select * from Customer;

#making orders table
create table Orders(
	Order_ID int primary key,
    Customer_ID int references Customer(Customer_ID),
    Book_ID int references Books(Boo_ID),
    Order_Date DATE,
    Quality int,
    Total_Amount numeric (10, 2)
);
 
select * from Orders;

-- Basics SQL query
#1 show all book whose genre is fiction
select * from Books
where Genre='Fiction';

#2. find book published after 1950
select * from Books
where Published_year>1950;

#3. list all customer from canada
select * from Customer
where Country='Canada';

#4. show order placed in november 2023
select * from orders
where Year(order_date)=2023 and Month(order_date)=11;

#5.retrive the total stocks of book availables
select sum(stock) as total_stock from Books;

#6 find details of most expensive books
select * from books
order by price desc limit 1;

#7 show all customer who ordered more than 1 quantity book
select * from Orders 
where Quantity>1;

#8. retrive all orders where total amount exceeds $20
select * from orders 
where total_amount>20;

#9 List all genre available in books tables
select Genre from books
group by genre;

#10 find the book with lowest stock
select * from books 
order by stock limit 1;

#11 calculated the total revenue generated from all orders
select sum(Total_Amount) as Revenue from orders;

-- Advanced queries
# 1. retrive the total number of books sold for each genre
select sum(orders.Quantity) as Total_Sold_books , books.genre
from orders
join books
on orders.Book_ID=Books.Book_ID
group by genre;

#2 find the avg price of books in 'fantasy' genre
select AVG(price) from books
where genre='Fantasy';

#3 list customers who have placed atleast 2 ordered   (checked)
select customer_id, count(order_id) as order_count
from orders
group by customer_id
having  count(order_ID)>=2;

#4 find the most frequently ordered books
select b.book_ID, b.Title, count(o.Book_ID) as total_orders
from  books as b
join
orders as o
on o.book_ID=b.book_ID
group by b.Book_ID, b.title
order by total_orders desc 
limit 1;

#5 show top 3 most expensive book of 'fantasy' genre
select * from books
where genre='Fantasy'
order by price desc limit 3;

#6 retrive the total quantity of book sold by each author
select b.author, sum(o.quantity) as total_sold
from books b
join 
orders o
on b.book_id=o.book_id
group by b.author;

#7 list the cities where customer who spent over $30 are located
SELECT distinct c.city, total_amount
from orders o
join customer c
on o.customer_id=c.customer_id 
where o.total_amount>30;

#8 find the customer who spent most on order
select c.customer_id, c.name, sum(o.total_amount) as total_spet
from customer c
join orders o 
on c.customer_id=o.customer_id
group by c.customer_id, c.name
order by total_spet desc limit 1;

#9.calculate the stock remaining after fullfilling all orders
select b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity), 0) as Ordered_Stock , b.stock- COALESCE(SUM(o.quantity),0) as Remaining_Quantity
from books b
left join orders o
on b.book_id=o.book_id
group by b.book_id
order by b.book_id;

#10.find total no of remaining stock from ordered stock
select sum(b.stock)-sum(o.quantity) as remaining_stock
from books b
join orders o
on b.book_id=o.book_id;





