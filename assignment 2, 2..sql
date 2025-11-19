-- 2. 
-- Who are the customers that have spent more than $100? 
-- Show the biggest spenders first.
-- Be sure to show all output columns in a well-formatted way.
-- If this requirement is unclear, do not ask me for clarification. 
-- Instead think, 
-- how would I like to see my name displayed?
-- how would I like to see money represented on a receipt?

-- Shows all the customers who have spent more than $100 in order of who spent the most.
	CONCAT(cu.first_name, ' ', cu.last_name) AS 'Customer Name', SUM(p.amount) AS 'Amount Spent'
	FROM sakila.customer cu 
	JOIN sakila.payment p 
	ON cu.customer_id = p.customer_id
	GROUP BY cu.customer_id, cu.first_name, cu.last_name 
	HAVING SUM(p.amount) > 100 
	ORDER BY SUM(p.amount) DESC
	;

