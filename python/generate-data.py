from faker import Faker
import pandas as pd
import random
from datetime import datetime, timedelta

fake = Faker()

NUM_BUYERS = 250
NUM_SELLERS = 250
NUM_ESCROW_OFFICERS = 30
NUM_LENDERS = 10
NUM_AGENTS = 60
NUM_TRANSACTIONS = 1000
NUM_TASKS = 3000
NUM_ISSUES = 300

branches = [
    "Austin",
    "Houston",
    "San Antonio",
    "Dallas"
]

lender_names = [
    "United Wholesale Mortgage",
    "Rocket Mortgage",
    "Navy Federal Credit Union",
    "Truist Bank",
    "Chase Bank",
    "Guild Mortgage",
    "Bank of America",
    "Wells Fargo Bank",
    "CrossCountry Mortgage",
    "Mr. Cooper"
]

transaction_types = [
    "Purchase",
    "Refinance",
    "Cash Sale"
]

transaction_status = [
    "Closed",
    "Pending",
    "Cancelled"
]

task_types = [
    "Title Search",
    "Balance With Lender",
    "Review Tax Cert",
    "Review Commitment",
    "Order Payoff",
    "Receive Closing Package",
    "Review Commitment",
    "Review Survey",
    "Confirm Closing"
]

issue_types = [
    "Missing Document",
    "Incorrect Payoff",
    "Wire Verification Issue",
    "Data Entry Error",
    "Title Exception"
]

severity_levels = [
    "Low",
    "Medium",
    "High"
]

# Generate Buyers

buyers = []

for i in range(1, NUM_BUYERS + 1):

    buyers.append({
        "buyer_id": i,
        "name": fake.name()
    })

buyers_df = pd.DataFrame(buyers)

# Generate Sellers

sellers = []

for i in range(1, NUM_SELLERS + 1):

    sellers.append({
        "seller_id": i,
        "name": fake.name()
    })

sellers_df = pd.DataFrame(sellers)

# Generate Escrow Officers

escrow_officers = []

for i in range(1, NUM_ESCROW_OFFICERS + 1):
    escrow_officers.append({
        "escrow_officer_id": i,
        "name": fake.name(),
        "branch": random.choice(branches)
    })

escrow_officers_df = pd.DataFrame(escrow_officers)

# Generate Lenders

lenders = []

for i in range(1, NUM_LENDERS + 1):
    lenders.append({
        "lender_id": i,
        "name": random.choice(lender_names)
    })

lenders_df = pd.DataFrame(lenders)

# Generate Agents

agents = []

for i in range(1, NUM_AGENTS + 1):
    agents.append({
        "agent_id": i,
        "name": fake.name()
    })

agents_df = pd.DataFrame(agents)

# Generate Transactions

transactions = []

for i in range(1, NUM_TRANSACTIONS + 1):

    open_date = fake.date_between(
        start_date="-2y",
        end_date="-6m"
    )

    closing_days = random.randint(15, 60)

    closing_date = (contract_date + timedelta(days=closing_days))

    status = random.choice(transaction_status)

    transactions.append({
        "transaction_id": i,
        "buyer_id": random.randint(1, NUM_BUYERS),
        "seller_id": random.randint(1, NUM_SELLERS),
        "buyer_agent_id": random.randint(1, NUM_AGENTS),
        "seller_agent_id": random.randint(1, NUM_AGENTS),
        "lender_id": random.randint(1, NUM_LENDERS),
        "escrow_officer_id": random.randint(1, NUM_ESCROW_OFFICERS),
        "transaction_type": random.choice(transaction_types),
        "sales_price": random.randint(150000, 900000),
        "loan_amount": random.randint(100000, 700000),
        "transaction_fee": random.randint(1500, 6000),
        "open_date": open_date,
        "closing_date": closing_date,
        "status": status
    })

transactions_df = pd.DataFrame(transactions)

# Generate Tasks

tasks = []

for i in range(1, NUM_TASKS + 1):

    tasks.append({
        "task_id": i,
        "transaction_id": random.randint(1, NUM_TRANSACTIONS),
        "task_type": random.choice(task_types),
        "status": random.choice(["Complete", "Pending"])
    })

tasks_df = pd.DataFrame(tasks)

# Generate Issues

issues = []

for i in range(1, NUM_ISSUES + 1):

    reported = fake.date_between(
        start_date="-2y",
        end_date="today"
    )

    resolved = (reported + timedelta(days=random.randint(1,10)))

    issues.append({
        "issue_id": i,
        "transaction_id": random.randint(1, NUM_TRANSACTIONS),
        "issue_type": random.choice(issue_types),
        "severity": random.choice(severity_levels),
        "date_reported": reported,
        "resolved_date": resolved
    })


issues_df = pd.DataFrame(issues)

# Export CSV Files

buyers_df.to_csv("../data/buyers.csv", index=False)
sellers_df.to_csv("../data/sellers.csv", index=False)
escrow_officers_df.to_csv("../data/escrow_officers.csv", index=False)
lenders_df.to_csv("../data/lenders.csv", index=False)
agents_df.to_csv("../data/agents.csv", index=False)
transactions_df.to_csv("../data/transactions.csv", index=False)
tasks_df.to_csv("../data/tasks.csv", index=False)
issues_df.to_csv("../data/issues.csv", index=False)

print("Escrow dataset generated successfully!")
