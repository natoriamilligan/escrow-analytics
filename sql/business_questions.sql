-- Which escrow officers have the shortest average closing times? 

SELECT AVG(closing_date - open_date), escrow_officer_name FROM escrow_officers
  JOIN transactions
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY escrow_officer_name
ORDER BY avg ASC
LIMIT 5;
    
-- How long does it typically take to close a transaction from opening to completion?

SELECT AVG(closing_date - open_date) FROM transactions;
