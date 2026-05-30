use amazon_sales_analysis;
desc amazon_sales;




SELECT 
    ROUND(SUM(amount),2) AS total_revenue
FROM amazon_sales;





SELECT 
    ship_state,
    ROUND(SUM(amount),2) AS revenue
FROM amazon_sales
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 10;




SELECT 
    category,
    SUM(qty) AS quantity_sold
FROM amazon_sales
GROUP BY category
ORDER BY quantity_sold DESC;




select month , round(sum(amount),2) as monthly_sales
from amazon_sales 
group by month 
order by month;




select status , count(*) as total_orders 
from amazon_sales 
group by status 
order by total_orders desc;




select b2b, round(sum(amount),2) as revenue
from amazon_sales 
group by b2b;


select sku, count(qty) as total_quantity
from amazon_sales
group by sku
order by total_quantity
limit 10;



select ship_state, round(sum(amount),2) as revenue,
round((sum(amount)/ (select sum(amount) from amazon_sales))*100,2) as revenue_percentage 
from amazon_sales
group by ship_state
order by revenue desc
limit 10;




select round((sum(case when status = 'Cancelled' then 1 else 0 end) 
/ count(*)) *100, 2) as cancellation_rate
from amazon_sales;




select category, round(sum(amount),2) as revenue 
from amazon_sales
group by category
order by revenue desc;



select month,round(sum(amount),2) as sales
from amazon_sales
group by month
order by sales desc 
limit 1;



select round(avg(amount),2) as average_order_value
from amazon_sales;



select ship_city, round(sum(amount),2) as revenue
from amazon_sales
group by ship_city
order by revenue desc
limit 10;





select fulfilment, count(*) as total_orders
from amazon_sales
group by fulfilment;