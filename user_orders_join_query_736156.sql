SELECT 
    u.user_id,
    u.username,
    u.email,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM 
    users u
INNER JOIN 
    orders o ON u.user_id = o.user_id
ORDER BY 
    u.user_id, o.order_date;
