-- Which escrow officers have the shortest average closing times? 

SELECT AVG(closing_date - open_date), escrow_officer_name FROM escrow_officers
  JOIN transactions
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY escrow_officer_name
ORDER BY avg ASC
LIMIT 1;
    
