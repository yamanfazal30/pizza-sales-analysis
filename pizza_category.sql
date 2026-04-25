-- Join the necessary tables to find the total quantity of each pizza category ordered.

USE pizza_hut;
-- SELECT column_list
-- FROM table1
-- [JOIN_TYPE] JOIN table2
-- ON table1.column_name = table2.column_name;

SELECT 
    pizza_types.category,
    SUM(orders_details.quantity) AS quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    orders_details ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;