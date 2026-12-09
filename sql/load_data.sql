COPY buyers
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/buyers.csv'
DELIMITER ','
CSV HEADER;

COPY sellers
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/sellers.csv'
DELIMITER ','
CSV HEADER;

COPY escrow_officers
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/escrow_officers.csv'
DELIMITER ','
CSV HEADER;

COPY lenders
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/lenders.csv'
DELIMITER ','
CSV HEADER;

COPY agents
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/agents.csv'
DELIMITER ','
CSV HEADER;

COPY transactions
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/transactions.csv'
DELIMITER ','
CSV HEADER;

COPY tasks
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/tasks.csv'
DELIMITER ','
CSV HEADER;

COPY issues
FROM 'C:/Users/nator/OneDrive/Desktop/escrow-analytics/data/issues.csv'
DELIMITER ','
CSV HEADER;
