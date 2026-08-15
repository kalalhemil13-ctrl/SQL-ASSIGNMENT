-- SESSION 8

drop table orders ; 

-- Create the Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    payment_method VARCHAR(20),
    amount DECIMAL(10, 2)
);


-- Insert 8 sample records
INSERT INTO Orders (order_id, user_id, payment_method, amount) VALUES
(1001, 101, 'UPI', 1250.50),
(1002, 102, 'Card', 3499.00),
(1003, 103, 'COD', 899.99),
(1004, 101, 'Wallet', 450.00),
(1005, 104, 'UPI', 2100.75),
(1006, 105, 'Card', 15999.00),
(1007, 102, 'COD', 350.00),
(1008, 106, 'Wallet', 720.25);   

select  payment_method, 
count(order_id) as method from orders 
group by payment_method ; 

select user_id , 
sum(amount) as total_spend
from orders 
group by user_id ; 


select  payment_method, 
avg(amount) as amount from orders 
group by payment_method 
having avg(amount) > 300 ; 


/*
Use WHERE to exclude specific records from the calculation entirely.

Scenario: Calculate the average order amount per payment method,
          but ignore any single order that is less than 100 
          (perhaps filtering out test transactions or cancellations).
          
          
          
Logic:	 The row with amount < 100 is removed before the average is calculated.


SELECT payment_method, AVG(amount) AS avg_amount
FROM Orders
WHERE amount >= 100  -- Filters individual rows first
GROUP BY payment_method;

Use HAVING to exclude entire categories based on their calculated statistics.

Scenario: Calculate the average order amount per payment method, 
		but only show methods where the final average is greater than 1000.
Logic: All rows are included in the calculation first; 
		then, entire payment methods (groups) with a low average are hidden.
        
        
        
SELECT payment_method, AVG(amount) AS avg_amount
FROM Orders
GROUP BY payment_method
HAVING AVG(amount) > 1000; -- Filters the resulting groups

*/
