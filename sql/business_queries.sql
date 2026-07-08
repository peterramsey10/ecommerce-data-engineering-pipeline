#==========================
#Total Revenue 
#==========================

SELECT
    SUM(amount) AS total_revenue
FROM warehouse.fact_sales;

#==========================
#Total Orders 
#==========================

SELECT COUNT(*) AS total_orders
FROM warehouse.fact_sales;

#==========================
#Average OrderValue
#==========================

SELECT
    ROUND(AVG(amount),2) AS average_order_value
FROM warehouse.fact_sales;


#==========================
#Top 10 Customers byRevenue
#==========================

SELECT

    c.customer_id,

    c.first_name,

    c.last_name,

    SUM(f.amount) AS total_spent

FROM warehouse.fact_sales f

JOIN warehouse.dim_customers c
ON f.customer_id = c.customer_id

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

ORDER BY total_spent DESC

LIMIT 10;

#==========================
#Best Selling Products
#==========================

SELECT

    p.product_name,

    SUM(f.quantity) AS total_sold

FROM warehouse.fact_sales AS f

JOIN warehouse.dim_products AS p
ON f.product_id = p.product_id

GROUP BY p.product_name

ORDER BY total_sold DESC

LIMIT 10;

#==========================
#Revenue by Category
#==========================


SELECT

    p.category,

    SUM(f.amount) AS revenue

FROM warehouse.fact_sales AS f

JOIN warehouse.dim_products AS p
ON f.product_id = p.product_id

GROUP BY p.category

ORDER BY revenue DESC;

#==========================
#Monthly Revenue
#==========================

SELECT

    d.year,

    d.month,

    SUM(f.amount) AS revenue

FROM warehouse.fact_sales AS f

JOIN warehouse.dim_dates AS d
ON f.order_date = d.full_date

GROUP BY
    d.year,
    d.month

ORDER BY
    d.year,
    d.month;

#==========================
#Top Cities by Revenue
#==========================

SELECT

    c.city,

    SUM(f.amount) AS revenue

FROM warehouse.fact_sales ASf

JOIN warehouse.dim_customers AS c
ON f.customer_id = c.customer_id

GROUP BY c.city

ORDER BY revenue DESC;


#==========================
#Running Total
#==========================

SELECT

    order_date,

    amount,

    SUM(amount) OVER(
        ORDER BY order_date
    ) AS running_total

FROM warehouse.fact_sales

ORDER BY order_date;

#==========================
#Rank Customers by Revenue
#==========================

SELECT

    customer_id,

    SUM(amount) AS revenue,

    RANK() OVER(
        ORDER BY SUM(amount) DESC
    ) AS customer_rank

FROM warehouse.fact_sales

GROUP BY customer_id;

