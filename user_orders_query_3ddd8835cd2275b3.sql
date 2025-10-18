-- SQL Query to join Users and Orders tables

-- Sample table structures for reference:
-- CREATE TABLE users (
--     id INT PRIMARY KEY,
--     name VARCHAR(100),
--     email VARCHAR(100)
-- );
-- 
-- CREATE TABLE orders (
--     id INT PRIMARY KEY,
--     user_id INT,
--     order_date DATE,
--     total_amount DECIMAL(10,2),
--     FOREIGN KEY (user_id) REFERENCES users(id)
-- );

SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    o.id AS order_id,
    o.order_date,
    o.total_amount
FROM 
    users u
INNER JOIN 
    orders o ON u.id = o.user_id
ORDER BY 
    u.name, o.order_date;
