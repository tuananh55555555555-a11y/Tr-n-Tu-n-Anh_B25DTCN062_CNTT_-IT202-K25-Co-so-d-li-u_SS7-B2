select SUM(total_spent)
from (
		select student_id, SUM(amount) as total_spent
		from Payments
		group by student_id
		having SUM(amount) > 10000000
    ) as vip;