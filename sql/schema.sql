CREATE TABLE buyers (
    buyer_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE sellers (
    seller_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE escrow_officers (
    escrow_officer_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    branch VARCHAR(25)
);

CREATE TABLE lenders (
    lender_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE agents (
    agent_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY,
    buyer_id INTEGER,
    seller_id INTEGER,
    buyer_agent_id INTEGER,
    seller_agent_id INTEGER,
    lender_id INTEGER,
    escrow_officer_id INTEGER,
    transaction_type VARCHAR(50),
    sales_price INTEGER,
    loan_amount INTEGER,
    transaction_fee INTEGER,
    open_date DATE,
    closing_date DATE,
    status VARCHAR(50),

    CONSTRAINT fk_buyer
        FOREIGN KEY (buyer_id)
        REFERENCES buyers(buyer_id),
  
    CONSTRAINT fk_seller
        FOREIGN KEY (seller_id)
        REFERENCES sellers(seller_id),

    CONSTRAINT fk_buyer_agent
        FOREIGN KEY (buyer_agent_id)
        REFERENCES agents(agent_id),

    CONSTRAINT fk_seller_agent
        FOREIGN KEY (seller_agent_id)
        REFERENCES agents(agent_id),

    CONSTRAINT fk_lender
        FOREIGN KEY (lender_id)
        REFERENCES lenders(lender_id),

    CONSTRAINT fk_escrow_officer
        FOREIGN KEY (escrow_officer_id)
        REFERENCES escrow_officers(escrow_officer_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    transaction_id INTEGER,
    task_type VARCHAR(50),
    creation_date DATE,
    completion_date DATE,

    CONSTRAINT fk_transaction_id
        FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id)
);

CREATE TABLE issues (
    issue_id INTEGER PRIMARY KEY,
    transaction_id INTEGER,
    issue_type VARCHAR(50),
    date_reported DATE,
    resolved_date DATE,

    CONSTRAINT fk_transaction_id
        FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id)
);
