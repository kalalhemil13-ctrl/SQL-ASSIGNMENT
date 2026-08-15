-- SESSION 14

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2)
);

INSERT INTO Orders (order_id, user_id, order_date, total_amount) VALUES
(101, 1, '2026-08-01', 450.00),
(102, 1, '2026-08-05', 320.50),
(103, 1, '2026-08-10', 550.00),
(104, 2, '2026-08-02', 200.00),
(105, 2, '2026-08-08', 600.00),
(106, 3, '2026-08-03', 150.00),
(107, 3, '2026-08-12', 250.00);   

SELECT 
    user_id,
    order_id,
    order_date,
    total_amount,
    LAG(total_amount) OVER (PARTITION BY user_id ORDER BY order_date) AS prev_order_amount
FROM Orders;   

SELECT 
    order_id,
    user_id,
    order_date,
    total_amount,
    LEAD(total_amount) OVER (PARTITION BY user_id ORDER BY order_date) AS next_order_amount
FROM Orders;   

SELECT 
    order_id,
    user_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (
        PARTITION BY user_id 
        ORDER BY order_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM Orders;   


SELECT 
    order_id,
    user_id,
    order_date,
    total_amount,
    AVG(total_amount) OVER (
        PARTITION BY user_id 
        ORDER BY order_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg
FROM Orders;
