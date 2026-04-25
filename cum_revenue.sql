-- Analyze the cumulative revenue generated over time.

SELECT 
    order_date,
    ROUND(SUM(revenue) OVER (ORDER BY order_date), 1) AS cum_revenue
FROM (
    SELECT 
        orders.order_date,
        SUM(orders_details.quantity * pizzas.price) AS revenue
    FROM orders_details
    JOIN orders 
        ON orders_details.order_id = orders.order_id
    JOIN pizzas 
        ON pizzas.pizza_id = orders_details.pizza_id
    GROUP BY orders.order_date
) AS sales;
