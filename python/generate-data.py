from faker import Faker
import pandas as pd
import random
from datetime import datetime, timedelta

fake = Faker()

NUM_CUSTOMERS = 500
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
    "Document Preparation",
    "Verify Funds",
    "Order Payoff",
    "Closing Package",
    "Final Review"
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

# Generate Customers

customers = []

for i in range(1, NUM_CUSTOMERS + 1):

    customers.append({
        "customer_id": i,
        "customer_name": fake.name(),
        "role": random.choice(["Buyer", "Seller"])
    })

customers_df = pd.DataFrame(customers)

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
