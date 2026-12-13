
 use E_commerce

 ------------------ Queries -------------------------
 -----------------           ---------------------

/* Q1. Customer Analysis ------

How many customers are registered in each country?     */

select country,count(user_name) as Total_Customers
from sales.Users
group by Country


/* Q2. Product Analysis -----

Which are the top 10 most expensive products, along with their company names and product categories?  */

select top 10 product_name,company_name,category_name,product_price
from sales.products p
inner join sales.companies c
on p.company_id = c.company_id
inner join sales.category cg
on p.Category_id = cg.Category_id
order by product_price desc


/* Q3. Order Analysis

How many orders are placed under each order status (Completed, Pending, Cancelled, and Refunded? */

select order_status,count(order_id) as Total_orders
from sales.orders
group by order_status


/* Q4. Payment Analysis

Which payment method is most commonly used by customers? */

select payment_method,count(user_name) as Total_users
from sales.Users u
inner join sales.orders o
on u.User_id = o.User_id
group by Payment_method
order by Total_users desc


/* Q5. Revenue Analysis

Which product categories generate the highest total revenue?*/

select category_name,sum(product_price) as Highest_reevenue
from sales.category cg
inner join sales.products p
on cg.Category_id = p.Category_id
group by Category_name
order by Highest_reevenue desc


/* Q6. Company Performance

Which companies generate the highest revenue from their products?*/

select company_name,product_name,sum(product_price) as Highest_revenue
from sales.companies c
inner join sales.products p
on c.Company_id = p.Company_id
group by product_name,Company_name
order by highest_revenue desc


/*  Q7. Customer Purchasing Behavior

Who are the top 10 customers based on their total purchase amount?*/

select top 10 user_name,sum(od.quantity * od.unit_price*(1- od.discount/100.0))
as Total_purchasing_amount
from sales.order_details od
inner join sales.orders o
on o.Order_id = od.Order_id
inner join sales.Users u
on o.User_id = u.User_id
where Order_status = 'completed'
group by user_name
order by Total_purchasing_amount desc


/* Q8. Monthly Sales Analysis

How does total monthly revenue change over time, and which month generates the highest revenue? */

select year(order_date) as Order_year,
month(order_date)as Order_month,
sum(od.quantity * od.unit_price * (1- od.discount/100.0)) as Monthly_revenue
from sales.Order_details od
inner join sales.orders o
on od.Order_id = o.Order_id
where Order_status = 'completed'
group by year(order_date),month(order_date)
order by monthly_revenue desc


/* Q9. Product Performance

Which 10 products have the highest sales quantity, and how much revenue does each product generate?*/

select top 10 product_name,od.quantity,sum(product_price) as Total_revenue
from sales.products p
inner join sales.order_details od
on p.product_id = od.product_id
group by product_name,quantity
order by total_revenue


/* Q11. Customer Segmentation

Which customers can be classified as high-value, medium-value, and low-value customers
based on their total spending? */

with customer_spending as 
 ( select user_name,sum(quantity * unit_price * (1 - discount/100.0)) as total_spending
 from sales.order_details od
 inner join sales.orders o
 on o.Order_id = od.order_id
 inner join sales.Users u
 on u.user_id = o.User_id
 group by user_name
)
select user_name,total_spending,
case
 when total_spending >= 50000
   then 'High_value'
 when total_spending >=20000
   then 'Medium_value'
else 'Low_value'
end as customer_segment
from customer_spending
order by total_spending desc


/* Q12. Company Performance Ranking

Rank all companies based on their total revenue and identify the top-performing 
company in each country.*/

