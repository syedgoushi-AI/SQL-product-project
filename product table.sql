CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category TEXT,
  price NUMERIC(10,2),
  stock_quantity INT,
  is_available BOOLEAN,
  added_on DATE
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  product_id INT,
  quantity INT,
  order_date DATE,
  customer_name VARCHAR(50),
  payment_method VARCHAR(50),
  CONSTRAINT fk_product FOREIGN KEY (product_id)
  REFERENCES products(product_id) ON DELETE CASCADE
);

select * from orders;
select * from products;

select o.order_id,o.customer_name,p.product_name,p.price
from orders o
join products p on o.product_id= p.product_id;


select p.product_name,o.order_id 
from orders o right join products p
on p.product_id= o.product_id;


select o.order_id,p.product_name,p.category
from products p join orders o 
on p.product_id = o.product_id
where p.category = 'Electronics';

select o.order_id, p.product_name,p.price
from products p join orders o 
on p.product_id = o.product_id
order by price DESC;

SELECT p.product_name, COUNT(o.order_id) AS total_orders
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name;

SELECT p.product_name, SUM(o.quantity * p.price) AS revenue
FROM products p JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_name;

SELECT p.product_name, SUM(o.quantity * p.price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM(o.quantity * p.price) > 2000;


SELECT DISTINCT o.customer_name
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE p.category = 'Fitness';

