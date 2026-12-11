-- Which escrow officers have the shortest average closing times? 

SELECT AVG(closing_date - open_date), escrow_officer_name FROM escrow_officers
  JOIN transactions
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY escrow_officer_name
ORDER BY avg ASC
LIMIT 5;
    
-- How long does it typically take to close a transaction from opening to completion?

SELECT AVG(closing_date - open_date) FROM transactions;

-- What are the most common escrow issues?

SELECT COUNT(issue_type) from issues
GROUP BY issue_type
ORDER By count DESC
LIMIT 1;

-- Which escrow officers have the highest issue rates after controlling for transaction volume? 

SELECT AVG(COUNT(transaction_id) / COUNT(issue)id)), escrow_officer_name FROM escrow_officers
  JOIN transactions
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
  JOIN issues
    ON transactions.transaction_id = issues.transaction_id
GROUP BY escrow_officer_name;
