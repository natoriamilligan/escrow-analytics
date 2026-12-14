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

WITH transactions_with_issues AS (
  SELECT transaction_id FROM issues
  GROUP BY transaction_id
)

SELECT escrow_officer, COUNT(transactions_with_issues.transaction_id) / COUNT(transactions.transaction_id) FROM transactions_with_issues
  JOIN transactions
    ON transactions_with_issues.transaction_id = transactions.transaction_id
GROUP BY escrow_officer;
