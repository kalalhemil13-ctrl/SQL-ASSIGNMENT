-- SESSION 7


-- Create the Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    total_amount DECIMAL(10, 2),
    order_date DATE
);



-- Insert 5 sample records (one with NULL total_amount)
INSERT INTO Orders (order_id, user_name, total_amount, order_date) VALUES
(101, 'Alice Johnson', 150.75, '2026-07-01'),
(102, 'Bob Smith', 89.99, '2026-07-02'),
(103, 'Charlie Brown', NULL, '2026-07-03'), -- Pending payment
(104, 'Diana Prince', 210.50, '2026-07-04'),
(105, 'Ethan Hunt', 45.00, '2026-07-05');   


select user_name ,
 count(order_id) as order_count
 from Orders
group by user_name  ; 

select avg(total_amount) from Orders ;


select max(total_amount) as highest , 
min(total_amount) as lowest 
from Orders ; 


select sum(total_amount) as total_sales
from Orders 
where total_amount is not null ;
