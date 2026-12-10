# 🛒 E-Commerce Order & Inventory Management System (SQL Project)


📌 Project Overview

This project features a relational database designed to manage the backend operations of an online retail store (similar to Amazon or Flipkart). The primary objective is to track customer orders, automate real-time inventory updates, and extract actionable business insights using SQL queries.

🗂️ Database Schema

The database (ecommerce_db) consists of 4 interconnected tables linked via Primary and Foreign Keys to ensure data integrity:
1. users: Stores customer profile details (user_id, name, email, city, signup_date).
2. products: Tracks store inventory, categories, pricing, and available stock (product_id, name, category, price, stock_quantity).
3. orders: Records customer orders and their fulfillment status (order_id, user_id, order_date, status).
4. order_items: Captures specific products, quantities, and purchase prices within each order (item_id, order_id, product_id, quantity, price_at_purchase).

⚙️ Key Technical Features & SQL Concepts Used

• Database Design & Normalization: Structured relational schema using Primary Keys, Foreign Keys, and constraints (UNIQUE, DEFAULT) to eliminate data redundancy.
• Inventory Automation (SQL Trigger): Implemented an AFTER INSERT trigger (update_stock_after_order) that automatically deducts ordered quantities from the products table whenever a new item is added to order_items.
• Business Data Analysis: Utilized INNER JOIN, LEFT JOIN, GROUP BY, HAVING, aggregate functions (SUM, COUNT), and conditional filtering (WHERE) to solve real-world retail problems.

📊 Key Business Insights & Recommendations

1. Category-Wise Revenue Performance

• Business Question: Which product category generates the highest revenue?
• Insight: The Electronics category generated the highest share of total revenue, driven primarily by high-ticket items like the Samsung Galaxy S24 and HP Pavilion Laptop.
• Recommendation: Focus targeted marketing campaigns and bundle offers on Electronics during peak seasons, while introducing promotional discounts to boost sales in slower-moving categories like Home & Kitchen.

2. Customer Retention & High-Value Buyers

• Business Question: Who are our top revenue-generating customers, and how many users place repeat orders?
• Insight: Aarav Sharma (Delhi) and Priya Verma (Mumbai) emerged as the highest spenders, with Aarav placing multiple orders.
• Recommendation: Introduce a Loyalty Rewards Program or early-access membership for top spenders and repeat buyers to improve long-term customer retention.

3. Stockout Risk & Inventory Health

• Business Question: Which high-demand products are at risk of running out of stock?
• Insight: Real-time stock tracking via the automated trigger flagged that high-demand electronics items dropped below 15 units.
• Recommendation: Set up automated reorder alerts when inventory hits the 15-unit threshold to prevent stockouts and lost sales opportunities.
