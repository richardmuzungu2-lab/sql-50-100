1. Write a query to select all data from the `Customers` table.
select * from Customers;
-- 2. Write a query to select the total number of products from the `Products` table.
select count (*) as total_number from Products;
-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.
select product_name, price
from products 
where price > 100;

-- 4. Write a query to find the average price of all products from the `Products` table.
select avg(price) as average_price from products;

-- 5. Write a query to find the total sales amount from the `Sales` table.
select sum (total_amount) as total sales amount from sales table;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
select distinct membership status from customer table;

-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
select concat(first_name, ' ', last_name,) as full_name;

-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
select * from products where category = 'Electronics';

-- 9. Write a query to find the highest price from the `Products` table.
select max(price) as highest price from product ;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
select s.product_id, 
count(s.quantity_sold) as number_of_sales
from sales s 
group by s.product_id;

-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
select product_id, sum(quantity) as total quantity sold;

-- 12. Write a query to find the lowest price of products in the `Products` table.
select min(price) as highest price from product ;

-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
select distinct customers first_name, c.last_name
from customers 
join sales on customer_id = customer_id 
join products p on product_id = product_id
where price > 1000;

-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and select the product name and total sales amount.
select p.name,s.total_amount
from sales s
join products p on s.product.id = p.product.id;

-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
select c.customer_id, c.first_name, c.last_name 
from customers c
join sales s
on c. customer_id = p.product_id
group by c.customer_id, c.first_name;

-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.
select c.customer_id, c.first_name, sum(s.total_amount) as total_spent
from Customers c
join sales s
on c.customer_id = s.customer_id
group by c.customer_id, c.first_name;

-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
select c1.first_name, c2.first_name
c1.membership_status
from customers c1
join customer c2
on c1.member_ship = c2.memberahip_status
and c1.customer_id <> s.product_id;

-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.
select p.product_name,
count(s.sales_id) as total_sales
from sales s
inner join products p
on s.product_id = p.product_id
group by p.product_name;

-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.
select * from products
where quantity = <10;
-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with sales greater than 5.
select p.product_id, s.quantity_sold
from sales s
join products p
on s.product_id = p.product_id
where s.quantity_sold > 5
-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
select distinct c.first_name, c.lastname
from customers c
join sales s 
on c.customers_id = s.sales_id 
join products p 
on s.product_id =p.product_id
where p.category in ('Electronics' or 'Appliances';
-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
select p.product_name, sum(total_amount) as total sales as.total_amount 
from sales s 
group by product_name;
-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.
select c.customer_id, c.first_name, s.sale_id, s.sale_date, s.sales_s.total_amount 
from customers c 
inner join sales s
on c.customer_id = s.customer_id
where year(s.sales_date ) = 2023;

-- 24. Write a query to find the customers with the highest total sales in 2023.
select c.customer_id,c.first_name, sum(s.total_amount) as total sales 
from customers c  
join sales s
on c.customer.id = s.customer_id
where year(s.sales_id) = 2023
group by c.customer id = c.customer_name
order by desc

-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.
Select p.product_id, p.product_name, p.price
From Products p
Join Sales s
on p.product_id = s.product_id
ORDER BY p.price asc
-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
select count(*) as total_customer
from 
-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
select count(s.sale_id) as total_sales
from sales s
join customers c on s.customer_id = c.customer_id
join Products on s.product_id = p.product_id
where c.membership_tier = 'Gold';

-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
select p.product_name, p.product_id, i.stock_quantity
from products p
join inventory i 
on p.product_id = i.product_id 
where i.stock_quantity < 10

-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.
select customer_id,
    sum(quantity) as total_quantity_bought
from  Sales
group by customer_id
having sum (quantity) > 5;

-- 30. Write a query to find the average quantity sold per product.
select avg (quantity) as average quantity sold
from sales 
group by product_id;

-- 31. Write a query to find the number of sales made in the month of December 2023.
select count as total_sales
from Sales
where year (sale_date) = 2023
and month(sale_date) = 12;

-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
select c.customer_id,c.customer_name,
    sum(s.total_amount ) as total_spent
from Customers c
join Sales s
on c.customer_id = s.customer_id
where year(s.sale_date) = 2023
group by c.customer_id, c.customer_name
order by total_spent desc;

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select p.product_id,p.product_name, i.stock_quantity
from Products p
join Sales s on p.product_id = s.product_id
join Inventory i on p.product_id = i.product_id
where i.stock_quantity < 5;

-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select 
    p.product_id,
    p.product_name,
    SUM(s.total_amount) AS total_sales
from Products p
join Sales s on p.product_id = s.product_id
group byp.product_id, p.product_name
order by total_sales desc;

-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select distinct c.customer_id, c.first_name,
c.last_name
from customer c
join c.customer_id = s.customer_id
where s.sale-date between c.registration_date
and c.registration_date + interval '7 days';

-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
select s.sale_id,s.customer_id, s.product_id,s.sale_date, s.quantity, s.sales_amount, p.product_name, p.price,
from Sales s
join products p2  p on s.product_id = p.product_id
where p.price between 100 and 500;

-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
select 
    customer_id,
    Count(*) as purchase_count
from Sales s
group bycustomer_id
order by purchase_count DESC
limit 1;
-- 38. Write a query to find the total quantity of products sold per customer.
select  customer_id,
    sum(quantity) as total_quantity_of products
from Sales
group by customer_id;

-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.
select p.product_id, p.product_name, i.stock_quantity,'high stock' as stock_type
from
    Inventory i
join Products p on i.product_id = p.product_id
where
    stock_quantity = (select max(stock_quantity) from Inventory)
union
select p.product_id,p.product_name,i.stock_quantity,'Low Stock' as stock_type
from Inventory i
join Products p on i.product_id = p.product_id
where stock_quantity = (select min(stock_quantity) from Inventory);

-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
select p.product_id,p.product_name,
    sum(s.total_amount) as total_sales
from Products p
join Sales s on p.product_id = s.product_id
where  p.product_name like '%Phone%'
group by p.product_id, p.product_name
order by total_sales desc;

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.
select c.customer_id, c.customer_name,p.product_name, sum(s.total_amount) as total_sales
from Customers c
inner join Sales s on c.customer_id = s.customer_id
inner join Products p on s.product_id = p.product_id
where  c.membership_tier = 'Gold'
group by c.customer_id, c.customer_name, p.product_name
order by total_sales ;

-- 42. Write a query to find the total sales of products by category.
select p.category,
    sum(s.sales_amount) as total_sales
from Products p
join  Sales s on p.product_id = s.product_id
group by  p.category
order by  total_sales desc;


-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
select p.product_name,
extract(year from s.sale_date) as year,
extract(month from s.sale_date) as month,
sum(s.total_amount) as total_sales
from Sales s join Products p
on s.product_id = p.product_id
group by p.product_name, year, month
order by year,month;

-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
select s.product_id,i.stock_quantity, sum(s.quantity) as total_sold
from Sales s
join Inventory i on s.product_id = i.product_id
group by  s.product_id, i.stock_quantity
having i.stock_quantity > 0;

-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select c.customer_id,c.customer_name,
    sum(s.sales_amount) as total_purchases
from Customers c
join Sales s on c.customer_id = s.customer_id
group by c.customer_id, c.first_name
order by total_purchases desc
limit 5;

-- 46. Write a query to calculate the total number of unique products sold in 2023.
Select count(distinct product_id) as unique_products_sold
from Sales s
where year(sale_date) = 2023;

-- 47. Write a query to find the products that have not been sold in the last 6 months.
select p.product_name
from products p 
left join Sales s
on p.product_id = s.product_id
and s.sale_date >= current_date - interval '6 months'
where s.product_id is null;

-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.

select p.product_id,p.product_name, sum(s.quantity) as total_quantity_sold
from Products p
join sales s on p.product_id = s.product_id
where p.price between 200 and 800
group by p.product_id, p.product_name
order by total_quantity_sold desc;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
select  c.customer_id,c.first_name,
    sum (s.sales_amount) as total_spent
from customers c
join Sales s on c.customer_id = s.customer_id
where year(s.sale_date) = 2023
group by c.customer_id, c.first_name
order by total_spent DESC
limit 1;

-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
select p.product_name, sum(s. quantity) as total_sales
from products p
join sales s
on p.product_id = s.product_id
where p.price > 200
group by p.product_name
having sum(s.quantity) > 100;

select * from customers
select * from clients
select * from sales
select *from clients limit 5
select * from products
## assignment TWO
SUBQUERY QUESTIONS
-- =====================================================

-- 51. Which customers have spent more than the average spending of all customers?
select c.customer_id, c.first_name,
sum(s.quantity_sold * p.price) as total_spent 
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
group by c.customer_id, c.first_name
having sum (p.price * s.quantity_sold) > (select avg(total_spent)
from( 
select sum(p.price* s.quantity_sold) as total_spent 
from sales group by customer_id
) as avg_spending
);
-- 52. Which products are priced higher than the average price of all products?
select product_name, price 
from products 
where price > (select avg(price) from products);

-- 53. Which customers have never made a purchase?
select c.customer_id, c.first_name
from customers c
where c.customer_id not in ( select distinct customer_id from sales);

-- 54. Which products have never been sold?
select p.product_id,p.product_name
from products p
where p.product_id not in ( select distinct product_id from sales);

-- 55. Which customer made the single most expensive purchase?
select c.customer_id, c.first_name,
MAX (s.quantity_sold * p.price) as expensive_purchase
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name
order by expensive_purchase desc
limit 2; 
-- 56. Which products have total sales greater than the average total sales across all products?
select p.product_id, p.product_name,
sum (s.quantity_sold * p.price) as total_sales
from products p
join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name
having sum (s.quantity_sold * p.price) > (
select avg (product_total)
from (
select sum (s.quantity_sold * p.price) as product_total 
from sales s join products p on s.product_id = p.product_id 
group by s.product_id
) as avg_product_sales
)
order by total_sales desc;

-- 57. Which customers registered earlier than the average registration date?
select c.registration_date, count(*)
from customers c
group by c.registration_date
having count (*) > 0
order by c.registration_date desc;

select c.first_name,c.registration_date
from customers c
where c.registration_date < '2022-11-30';

-- 58. Which products have a price higher than the average price within their own category?
select p.product_id, p.product_name, p.category, p.price 
from products p 
where p.price > ( select avg (price)
from products
where category = p.category 
);


-- 59. Which customers have spent more than the customer with ID = 10?
select c.customer_id, c.first_name
from customers c
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name
having sum (s.quantity_sold * p.price) >
       (select sum(s.quantity_sold  * p.price)
       from sales s
       join products p on s.product_id = p. product_id 
       where customer_id = 10);


-- 60. Which products have total quantity sold greater than the overall average quantity sold?

select p.product_id, p.product_name,
sum(s.quantity_sold) as total_quantity_sold
from products p
join sales s on p.product_id = s.product_id 
group by p.product_id, p.product_name 
having sum(s.quantity_sold) >(
select avg(quantity_per_product)
from(
select sum( s.quantity_sold ) as quantity_per_product
from sales s 
group by s.product_id )
as avg_quantity);


-- =====================================================
-- COMMON TABLE EXPRESSIONS (CTEs)
-- =====================================================

-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
with customer_expenditure as (
select c.customer_id, c.first_name, sum(s.quantity_sold * p.price) as total_spending from customers c
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id = p.product_id
group by c.customer_id, c.first_name 
)
select customer_id, first_name, total_spending
from customer_expenditure 
order by total_spending 
limit 5;
-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.
with product_quantity as (
select p.product_id, p.product_name,
sum(s.quantity_sold) as total_quantity_sold
from products p 
join sales s on p.product_id = s.product_id 
group by p.product_id, p.product_name
)
select product_id, product_name, total_quantity_sold
from product_quantity
order by total_quantity_sold desc
limit 3;

-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.
with category_sales as (
select p.category,
sum(s.quantity_sold * p.price) as total_revenue 
from products p 
join sales s on p.product_id = s.product_id  
group by p.category 
)
select category, total_revenue
from category_sales 
order by total_revenue desc
limit 2;

-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.
with customer_purchase as (
select 
c.customer_id, c.first_name, 
count(*) as no_of_purchases
from customers c 
join sales s on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name
)
select customer_id, first_name, no_of_purchases
from customer_purchase
where no_of_purchases  > 2
order by no_of_purchases desc;

-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.
with product_quantity as (
select p.product_id, p.product_name, sum(s.quantity_sold) as total_quantity
from products p
join sales s on p.product_id = s.product_id 
group by p.product_id, p.product_name
)
select product_id, product_name, total_quantity
from product_quantity 
where total_quantity > (select avg(total_quantity ) from product_quantity)
order by total_quantity desc;

-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.
with customer_spending as
( select c.customer_id, c.first_name,
sum (s.quantity_sold * p.price ) as total_spent
from customers c 
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id =p.product_id 
group by c.customer_id, c.first_name 
)
select customer_id,first_name, total_spent
from customer_spending
where total_spent > (select avg(total_spent) from customer_spending )
order by total_spent desc;

-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.
with total_product_revenue as(
select p.product_id, p.product_name, 
sum(s.quantity_sold * p.price) as total_revenue
from products p 
join sales s on p.product_id = s.product_id 
group by p.product_id,p.product_name 
)
select product_id, product_name, total_revenue
from total_product_revenue 
order by total_revenue desc;
-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.
with total_monthly_sales as(
select 
date_trunc('month', s.sale_date) as sale_month,
sum (s.quantity_sold * p.price ) as monthly_revenue
from sales s
join products p on s.product_id = p.product_id 
group by sale_month
)
select *
from total_monthly_sales 
order by monthly_revenue desc 
limit 1;


-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.
with product_customers as (select p.product_id, p.product_name,
count (distinct s.customer_id ) as good_customers
from products p 
join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name)
select product_id, product_name, good_customers
from product_customers 
where good_customers > 3;
-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.
with product_quantity as
(select p.product_id, p.product_name, 
sum(s.quantity_sold) as total_quantity
from products p
join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name )
select product_id, product_name, total_quantity
from product_quantity 
where total_quantity < (select avg(total_quantity) from product_quantity)
order by total_quantity asc;



-- =====================================================
-- WINDOW FUNCTION QUESTIONS
-- =====================================================

-- 71. Rank customers based on the total amount they have spent.
select c.customer_id, c.first_name, sum(s.quantity_sold * p.price) as total_spent,
rank() over (order by sum (s.quantity_sold * p.price) desc) as spend_rank 
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
group by c.customer_id, c.first_name 
order by spend_rank;

-- 72. Rank products based on total quantity sold.
select p.product_id, p.product_name,
sum (s.quantity_sold) as total_quanity_sold,
rank() over (order by sum (s.quantity_sold)desc) as quantity_ranked
from products p 
join sales s on p.product_id  = s.product_id 
group by p.product_id, p.product_name 
order by quantity_ranked;

-- 73. Identify the 3rd highest spending customer.
with customer_spending as ( select c.customer_id, c.first_name,
sum(s.quantity_sold * p.price) as total_spent,
rank() over(order by sum (s.quantity_sold * p.price) desc) as rank 
from customers c 
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name )
select customer_id, first_name, total_spent
from customer_spending
where rank = 3;

-- 74. Identify the 2nd most expensive product
select product_id, product_name, price 
from(
select product_id, product_name, price,
rank() over (order by price desc) as rank
from products p 
)
where rank = 2;

-- 75. Show the ranking of products within each category based on price.
select product_id, product_name, category, price, 
rank() over (partition by category order by price desc) as rank_category
from products p 
order by category, rank_category;

-- 76. Show the ranking of customers based on the number of purchases they made.
with customer_purchases as (
select c.customer_id, c.first_name, count(*) as no_of_purchases,
rank() over (order by count(*) desc) as purchase_rank 
from customers c
join sales s on c.customer_id = s.customer_id
group by c.customer_id, c.first_name 
)
select customer_id, first_name, no_of_purchases, purchase_rank 
from customer_purchases 
order by purchase_rank;

-- 77. Show the running total of sales amounts ordered by sale_date.
select s.sale_date,
sum(s.quantity_sold * p.price) as daily_sales,
sum(sum(s.quantity_sold * p.price)) over (order by s.sale_date) as total_running
from sales s 
join products p on s.product_id = p.product_id 
group by s.sale_date
order by s.sale_date;

-- 78. Show the previous sale amount for each sale ordered by sale_date.
select
s.sale_date,
(s.quantity_sold * p.price) as sale_amount,
lag(s.quantity_sold * p.price) over (order by s.sale_date ) as previous_sale_amount
from sales s
join products p on s.product_id = p.product_id
order by s.sale_date;

-- 79. Show the next sale amount for each sale ordered by sale_date.
select
s.sale_date,
(s.quantity_sold * p.price) as sale_amount,
lead(s.quantity_sold * p.price ) over (order by s.sale_date ) as next_sale_amount
from sales s
join products p on s.product_id = p.product_id
order by s.sale_date;

-- 80. Divide customers into 4 groups based on total spending.
with customer_spending as ( select c.customer_id, c.first_name,
sum(s.quantity_sold * p.price) as total_spent 
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name )
select 
customer_id,
first_name,
total_spent,
ntile(4) over (order by total_spent desc) as spending_group
from customer_spending 
order by total_spent desc;


-- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================

-- 81. Which customers bought products in more than one category?
select 
c.customer_id, c.first_name,
count(distinct p.category) as num_categories
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name
having count (distinct p.category) > 1
order by num_categories desc;

-- 82. Which customers purchased products within 7 days of registering?
 select distinct
 c.customer_id, c.first_name, c.registration_date,
 min(s.sale_date) as first_purchase_date
 from customers c
 join sales s on c.customer-id = s.customer_id
 where s.sale_date <= c.registration_date + interval '7 days'
 group by c.customer_id,c.first_name,c.registration_date
 order by c.registration_date;

-- 83. Which products have lower stock remaining than the average stock quantity?
 select product_id, product_name, stock_quantity
 from products p where stock_quantity < (select avg(stock_quantity) from products)
 order by stock_quantity asc;

-- 84. Which customers purchased the same product more than once?
select c.customer_id, c.first_name, p.product_id, product_name,
count(*) as purchase_count
from customers c
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id = p.product_id
group by c.customer_id, c.first_name, p.product_id,p.product_name 
having count(*) > 1
order by purchase_count desc;

-- 85. Which product categories generated the highest total revenue?
select p.category, sum(s.quantity_sold * p.price) as total_revenue
from products p 
join sales s on p.product_id = s.product_id
group by p.category
order by total_revenue desc;

-- 86. Which products are among the top 3 most sold products?
with product_sales as(
select p.product_id, p.product_name, sum(s.quantity_sold) as total_sold,
rank() over (order by sum (s.quantity_sold) desc) as sales_rank
from products p
join sales s on p.product_id = s.product_id 
group by p.product_id,p.product_name)
select product_id, product_name, total_sold
from product_sales 
where sales_rank <= 3
order by sales_rank;

-- 87. Which customers purchased the most expensive product?
with most_expensive as ( select product_id from products p order by price desc limit 1)
select distinct c.customer_id, c.first_name
from customers c join sales s on c.customer_id = s.customer_id
where s.product_id = (select product_id from most_expensive);

-- 88. Which products were purchased by the highest number of unique customers?
select p.product_id, p.product_name,
count(distinct s.customer_id) as unique_customers
from products p
join sales s on p.product_id = s.product_id 
group by p.product_id, p.product_name
order by unique_customers desc;

-- 89. Which customers made purchases above the average sale amount?
with avg_sales as (
select avg(quantity_sold * price) as avg_amount
from sales s 
join products p on s.product_id = p.product_id 
)
select distinct 
c.customer_id, c.first_name
from customers c
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id = p.product_id 
where (s.quantity_sold * p.price) > (select avg_amount from avg_sales);
-- 90. Which customers purchased more products than the average quantity purchased per customer?

with customer_qty as (select c.customer_id, c.first_name,
sum(s.quantity_sold) as total_qty
from customers c 
join sales s on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name),
avg_qty as ( select avg(total_qty) as average_qty
from customer_qty
)
select customer_id, first_name, total_qty
from customer_qty
where total_qty >(select average_qty from avg_qty)
order by total_qty desc;
   

-- =====================================================
-- ADVANCED WINDOW + ANALYTICAL PROBLEMS
-- =====================================================

-- 91. Which customers rank in the top 10% of spending?
with customer_sending as ( 
select
c.customer_id,
c.first_name,
sum(s.quantity_sold * p.price) as total_spent
from customers c
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id
group by c.customer_id, c.first_name
),
ranked as (
select
customer_id, 
first_name,
total_spent,
ntile(10) over (order by total_spent desc) as percentile_group
from customer_sending
)
select 
customer_id,
first_name,
total_spent,
percentile_group
from ranked 
where percentile_group = 1
order by total_spent desc;


-- 92. Which products contribute to the top 50% of total revenue?
with product_revenue as (
select 
  p.product_id,
  p.product_name,
  sum(s.quantity_sold * p.price) as revenue,
  sum(sum(s.quantity_sold * p.price) over() as grand_total
  from products p
  join sales s on p.product_id = s.product_id 
  group by p.product_id, p.product_name 
  ),
  cumulative as (
  select 
  product_id,
  product_name,
  revenue,
  sum(revenue) over(order by revenue desc ) as running_total,
  grand_total 
  from product_revenue
  )
  select product_id, product_name,revenue
  from cumulative 
  where running_total <= grand_total * 0.5
  order by revenue desc;

-- 93. Which customers made purchases in consecutive months?
with monthly_purchases as (
select distinct 
c.customer_id,
c.first_name,
date_trunc ('month', s.sale_date) as purchase_month
from customers c
join sales s on c.customer_id = s.customer_id 
),
consecutive as (
select 
customer_id,
first_name,
purchase_month,
lag(purchase_month) over (partition by customer_id order by purchase_month) as prev_month
from monthly_purchases
)
select distinct customer_id, first_name
from consecutive
where purchase_month = prev_month + interval '1 month';

-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?
select 
p.product_id,
p.product_name,
p.stock_quantity,
coalesce(sum(s.quantity_sold), 0) as total_sold,
abs(p.stock_quantity - coalesce (sum(s.quantity_sold), 0)) as difference
from products p
left join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name, p.stock_quantity 
order by difference desc limit 1;

-- 95. Which customers have spending above the average spending of their membership tier? 
with customer_spending as (
select c.customer_id, c.first_name, c.membership_status,
sum(s.quantity_sold * p.price) as total_spent
from customers c
join sales s on c.customer_id = s.customer_id 
join products p on s.product_id = p.product_id 
group by c.customer_id, c.first_name,c.membership_status
),
avg_tier as (
select
membership_status,
avg(total_spent)as avg_tier_spending
from customer_spending
group by membership_status 
)
select 
cs.customer_id,
cs.first_name,
cs.total_spent,
ta.avg_tier_spending
from customer_spending cs
join avg_tier  ta on cs. membership_status = ta.membership_status 
where cs.total_spent > ta.avg_tier_spending 
order by cs.total_spent desc;


-- 96.products have higher sales than the average sales within their category?
with category_product_sales as (
select p.product_id, p.product_name,p.category, 
sum(s.quantity_sold) as product_sales,
avg(sum( s.quantity_sold) over (partition by p.category) as avg_category_sales
from products p 
join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name, p.category
)
select
product_id,
product_name,
category,
product_sales,
avg_category_sales
from category_product_sales
where product_sales > avg_category_sales
by category, product_sales desc;

-- 97. Which customer made the largest single purchase relative to their total spending?
with customer_purchases as (
select 
c.customer_id,
c.first_name,
s.quantity_sold * p.price as single_purchase,
sum(s.quantity_sold * price) over (partition by c.customer_id) as total_spent
from customers c 
join sales s on c.customer_id = s.customer_id
join products p on s.product_id = p.product_id 
)
select 
customer_id,
first_name,
max(single_purchase) as largest_single_purchase,
max(total_spent) as total_spent,
max(single_purchase):: float / max(total_spent) as ratio 
from customer_purchases
group by customer_id, first_name
order by ratio desc 
limit 1;

-- 98. Which products rank among the top 3 most sold products within each category?
with ranked_products as(
select 
p.product_id,
p.product_name,
p.category,
sum(s.quantity_sold) as total_sold,
rank () over (partition by p.category order by sum(s.quantity_sold) desc)as rank_in_category
from products p
join sales s on p.product_id = s.product_id
group by p.product_id,product_name,p.category 
)
select product_id,product_name, category, total_sold, rank_in_category
from ranked_products 
where rank_in_category <= 3
order by category, rank_in_category ;
-- 99. Which customers are tied for the highest total spending?
with customer_spending as ( 
select 
c.customer_id,
c.first_name,
sum(s.quantity_sold * p.price) as total_spent,
rank() over (order by sum( s.quantity_sold * p.price) desc) as spending_rank
from customers c 
join sales s on c.customer_id = s.customer_id
join products p on s.product_id =p.product_id
group by c.customer_id, c.first_name
)
select customer_id, first_name, total_spent
from customer_spending
where spending_rank = 1
order by total_spent desc;


-- 100. Which products generated sales every year present in the dataset?
with years as(
select distinct date_part('year',sale_date) as sale_year
from sales
),
product_years as (
select p.product_id,
p.product_name,
count(distinct date_part('year', s.sale_date)) as years_with_sales
from products p
join sales s on p.product_id = s.product_id 
group by p.product_id, p.product_name 
)
select product_id, product_name
from product_years 
where years_with_sales = (select count(*) from years)
order by product_name;
