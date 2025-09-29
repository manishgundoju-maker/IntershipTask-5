# IntershipTask-5
Task 5: SQL Joins.
We’ll assume two related tables (like you did earlier with employees):

Example Tables

Customers :

customer_id

customer_name

city

Orders :

order_id

customer_id (foreign key from Customers)

order_date

amount

Explanation :

INNER JOIN → Shows only the customers who have placed orders (matching rows in both tables).

LEFT JOIN → Shows all customers, and their orders if available. Customers with no orders will still appear (order columns = NULL).

RIGHT JOIN → Shows all orders, and customer details if available. Orders without a matching customer will still appear (customer columns = NULL).

FULL JOIN → Shows everything: all customers and all orders, even if they don’t match.
