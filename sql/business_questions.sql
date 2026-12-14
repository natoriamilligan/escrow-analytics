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
  SELECT DISTINCT transaction_id FROM issues
)

SELECT transactions.escrow_officer_id, escrow_officers.escrow_officer_name, (COUNT(transactions_with_issues.transaction_id)::numeric / COUNT(transactions.transaction_id)) * 100 AS issue_rate FROM transactions
  LEFT JOIN transactions_with_issues
    ON transactions_with_issues.transaction_id = transactions.transaction_id
  LEFT JOIN escrow_officers
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY transactions.escrow_officer_id, escrow_officers.escrow_officer_name
ORDER BY issue_rate DESC;

-- How does performance vary by branch?

SELECT COUNT(transaction_id), branch FROM transactions
  JOIN escrow_officers
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY branch;

-- Which escrow officers handles the most volume?

SELECT COUNT(*), escrow_officers.escrow_officer_name FROM transactions
  JOIN escrow_officers
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY escrow_officer_name
ORDER BY count DESC
LIMIT 5;

-- How quickly are issues being resolved?

SELECT AVG(resolved_date - date_reported) FROM issues;

-- Which branch generates the most revenue?

SELECT SUM(transaction_fee), branch FROM transactions
  JOIN escrow_officers
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
GROUP BY branch;
