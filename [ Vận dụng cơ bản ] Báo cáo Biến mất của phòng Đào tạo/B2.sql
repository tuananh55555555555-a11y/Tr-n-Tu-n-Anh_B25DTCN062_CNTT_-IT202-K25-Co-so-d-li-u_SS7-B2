SELECT SUM(total_spent)
FROM (                
    SELECT student_id, SUM(amount) AS total_spent                
    FROM payments                
    GROUP BY student_id                
    HAVING SUM(amount) > 1000000                
) AS student_payments_sum;
