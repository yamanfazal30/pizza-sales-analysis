-- Identify the highest-priced pizza.


-- SELECT column_names
-- FROM table1
-- INNER JOIN table2
-- ON table1.column_name = table2.column_name;

SELECT 
    pizza_types.name, pizzas.price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;

