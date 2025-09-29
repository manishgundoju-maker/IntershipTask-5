-- 1. INNER JOIN: Return rows where customers have matching orders
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM Customers c
INNER JOIN Orders o
  ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN: Return all customers, even if they don’t have orders
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM Customers c
LEFT JOIN Orders o
  ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN: Return all orders, even if they don’t have a matching customer
-- (Note: RIGHT JOIN works in MySQL, but not in SQLite)
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM Customers c
RIGHT JOIN Orders o
  ON c.customer_id = o.customer_id;

-- 4. FULL JOIN: Return all customers and all orders, matched where possible
-- (SQLite doesn’t support FULL JOIN directly; use UNION of LEFT + RIGHT instead)
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM Customers c
LEFT JOIN Orders o
  ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM Customers c
RIGHT JOIN Orders o
  ON c.customer_id = o.customer_id;
