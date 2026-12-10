use ecommerce_db
Database changed
mysql> select * from Users;
+---------+--------------+------------------------+-----------+-------------+
| User_ID | Name         | Email                  | City      | Signup_Date |
+---------+--------------+------------------------+-----------+-------------+
|       1 | Aarav Sharma | aarav.sharma@gmail.com | Delhi     | 2025-01-15  |
|       2 | Priya Verma  | priya.verma@yahoo.com  | Mumbai    | 2025-02-10  |
|       3 | Rohan Gupta  | rohan.g@outlook.com    | Bangalore | 2025-02-22  |
|       4 | Ananya Singh | ananya.singh@gmail.com | Pune      | 2025-03-05  |
|       5 | Vikram Patel | vikram.p@gmail.com     | Ahmedabad | 2025-03-18  |
|       6 | Sneha Reddy  | sneha.reddy@gmail.com  | Hyderabad | 2025-04-01  |
+---------+--------------+------------------------+-----------+-------------+
6 rows in set (0.01 sec)

mysql> select * from Products;
+------------+-----------------------------+----------------+----------+----------------+
| Product_ID | Name                        | Category       | Price    | Stock_quantity |
+------------+-----------------------------+----------------+----------+----------------+
|          1 | Samsung Galaxy S24          | Electronics    | 74999.00 |             11 |
|          2 | boAt Rockerz 450 Headphones | Electronics    |  1499.00 |             40 |
|          3 | Cotton Printed Kurta        | Fashion        |   899.00 |             50 |
|          4 | Nike Running Shoes          | F00twear       |  4500.00 |             20 |
|          5 | Milton Thermosteel Bottle   | Home & Kitchen |   750.00 |             60 |
|          6 | HP Pavilion Laptop          | Electronics    | 58000.00 |              8 |
+------------+-----------------------------+----------------+----------+----------------+
6 rows in set (0.02 sec)

mysql> show tables;
+------------------------+
| Tables_in_ecommerce_db |
+------------------------+
| order_items            |
| orders                 |
| products               |
| users                  |
+------------------------+
4 rows in set (0.02 sec)

mysql> select * from orders;
+----------+---------+---------------------+-----------+
| Order_ID | User_ID | Order_Date          | Status    |
+----------+---------+---------------------+-----------+
|        1 |       1 | 2026-12-08 20:20:48 | Delivered |
|        2 |       2 | 2026-12-08 20:20:48 | Delivered |
|        3 |       3 | 2026-12-08 20:20:48 | Shipped   |
|        4 |       4 | 2026-12-08 20:20:48 | Delivered |
|        5 |       1 | 2026-12-08 20:20:48 | Pending   |
|        6 |       5 | 2026-12-08 20:20:48 | Cancelled |
+----------+---------+---------------------+-----------+
6 rows in set (0.01 sec)

mysql> select * from order_items;
+---------+----------+------------+----------+-------------------+
| Item_ID | Order_ID | Product_ID | Quantity | Price_at_Purchase |
+---------+----------+------------+----------+-------------------+
|       1 |        1 |          1 |        1 |          74999.00 |
|       2 |        1 |          2 |        2 |           1499.00 |
|       3 |        2 |          3 |        3 |            899.00 |
|       4 |        3 |          4 |        1 |           4500.00 |
|       5 |        4 |          5 |        2 |            750.00 |
|       6 |        5 |          6 |        1 |          58000.00 |
|       7 |        2 |          1 |        2 |          74999.00 |
|       8 |        2 |          1 |        2 |          74999.00 |
+---------+----------+------------+----------+-------------------+
8 rows in set (0.02 sec)

mysql> create trigger update_stock_after_order
    -> after insert on order_items
    -> for each row
    -> update products
    -> set stock_quantity = stock_quantity-new.quantity
    -> where product_id = new.product_id;
Query OK, 0 rows affected (0.01 sec)

mysql> select product_id, name, stock_quantity from products where product_id=1;
+------------+--------------------+----------------+
| product_id | name               | stock_quantity |
+------------+--------------------+----------------+
|          1 | Samsung Galaxy S24 |             11 |
+------------+--------------------+----------------+
1 row in set (0.00 sec)

mysql> insert into order_items (order_id, product_id, quantity, price_at_purchase) values (2, 1, 2, 74999.00);
Query OK, 1 row affected (0.01 sec)

mysql> select product_id, name, stock_quantity from products where product_id=1;
+------------+--------------------+----------------+
| product_id | name               | stock_quantity |
+------------+--------------------+----------------+
|          1 | Samsung Galaxy S24 |              9 |
+------------+--------------------+----------------+
1 row in set (0.00 sec)

mysql> insert into order_items (order_id, product_id, quantity, price_at_purchase) values (2, 1, 1, 74999.00);
Query OK, 1 row affected (0.01 sec)

mysql> select product_id, name, stock_quantity from products where product_id=1;
+------------+--------------------+----------------+
| product_id | name               | stock_quantity |
+------------+--------------------+----------------+
|          1 | Samsung Galaxy S24 |              8 |
+------------+--------------------+----------------+
1 row in set (0.00 sec)

mysql> select p.category, sum(oi.quantity*oi.price_at_purchase) as total_revenue
    -> from products p
    -> join order_items oi on p.product_id = oi.product_id
    -> group by p.category
    -> order by total_revenue desc;
+----------------+---------------+
| category       | total_revenue |
+----------------+---------------+
| Electronics    |     660990.00 |
| F00twear       |       4500.00 |
| Fashion        |       2697.00 |
| Home & Kitchen |       1500.00 |
+----------------+---------------+
4 rows in set (0.00 sec)

mysql> select u.name, u.city, sum(oi.quantity*oi.price_at_purchase) as total_spent
    -> from users u
    -> join orders o on u.user_id = o.user_id
    -> join order_items oi on o.order_id oi.order_id
    -> group by u.user_id, u.name, u.city
    -> order by total_spent desc
    -> limit 3;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'oi.order_id
group by u.user_id, u.name, u.city
order by total_spent desc
limit 3' at line 4
mysql> select u.name, u.city, sum(oi.quantity*oi.price_at_purchase) as total_spent
    -> from users u
    -> join orders o on u.user_id = o.user_id
    -> join order_items oi on o.order_id = oi.order_id
    -> group by u.user_id, u.name, u.city
    -> order by total_spent desc
    -> limit 3;
+--------------+-----------+-------------+
| name         | city      | total_spent |
+--------------+-----------+-------------+
| Priya Verma  | Mumbai    |   527690.00 |
| Aarav Sharma | Delhi     |   135997.00 |
| Rohan Gupta  | Bangalore |     4500.00 |
+--------------+-----------+-------------+
3 rows in set (0.00 sec)

mysql> select name, category, stock_quantity
    -> from products
    -> where stock_quantity<15;
+--------------------+-------------+----------------+
| name               | category    | stock_quantity |
+--------------------+-------------+----------------+
| Samsung Galaxy S24 | Electronics |              8 |
| HP Pavilion Laptop | Electronics |              8 |
+--------------------+-------------+----------------+
2 rows in set (0.00 sec)

mysql> select u.name, count(o.order_id) as total_orders
    -> from users u
    -> join orders o on u.user_id = o.user_id
    -> group by u.user_id, u.name
    -> having count(o.order_id)>1;
+--------------+--------------+
| name         | total_orders |
+--------------+--------------+
| Aarav Sharma |            2 |
+--------------+--------------+
1 row in set (0.00 sec)

mysql> select p.name, p.category, p.price
    -> from products p
    -> left join order_items oi on p.product_id = oi.product_id
    -> where oi.item_id is null;
Empty set (0.00 sec)

mysql> select status, count(order_id) as order_count
    -> from orders
    -> group by status;
+-----------+-------------+
| status    | order_count |
+-----------+-------------+
| Cancelled |           1 |
| Delivered |           3 |
| Pending   |           1 |
| Shipped   |           1 |
+-----------+-------------+
4 rows in set (0.00 sec)

