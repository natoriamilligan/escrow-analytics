CREATE VIEW escrow_officer_performance AS

WITH transactions_with_issues AS (
  SELECT DISTINCT transaction_id FROM issues
),

issue_metrics AS (
  SELECT AVG(issues.resolved_date - date_reported) AS issue_resolution_time, transaction_id FROM issues
  GROUP BY transaction_id
)

SELECT 
    transactions.escrow_officer_id, 
    escrow_officers.escrow_officer_name, 
    COUNT(transactions.transaction_id) AS transaction_count, 
    (COUNT(transactions_with_issues.transaction_id)::numeric / COUNT(transactions.transaction_id)) * 100 AS issue_rate,
    AVG(issue_metrics.issue_resolution_time) AS issue_resolution_time,
    AVG(transactions.closing_date - transactions.open_date) AS avg_closing_time,
    SUM(transactions.transaction_fee) AS revenue,
    escrow_officers.branch
FROM transactions
  LEFT JOIN transactions_with_issues
    ON transactions_with_issues.transaction_id = transactions.transaction_id
  LEFT JOIN escrow_officers
    ON escrow_officers.escrow_officer_id = transactions.escrow_officer_id
  LEFT JOIN issue_metrics
    ON issue_metrics.transaction_id = transactions.transaction_id
GROUP BY transactions.escrow_officer_id, escrow_officers.escrow_officer_name, escrow_officers.branch;
