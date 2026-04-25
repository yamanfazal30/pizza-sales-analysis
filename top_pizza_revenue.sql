-- Determine the top 3 most ordered pizza types based on revenue.

-- SELECT column_list
-- FROM table1
-- [JOIN_TYPE] JOIN table2
-- ON table1.column_name = table2.column_name;

SELECT 
    pizza_types.name,
    ROUND(SUM(orders_details.quantity * pizzas.price),
            0) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizzas.pizza_type_id = pizza_types.pizza_type_id
        JOIN
    orders_details ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue
LIMIT 3;

