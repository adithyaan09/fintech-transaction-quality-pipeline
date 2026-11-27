import pandas as pd

data = [
    {"txn_id": "TXN_1001", "account_code": "ACC_01", "amount": 1250.00, "currency": "INR", "channel": "UPI", "status": "COMPLETED"},
    {"txn_id": "TXN_1002", "account_code": "ACC_01", "amount": 450.50,  "currency": "INR", "channel": "UPI", "status": "COMPLETED"},
    {"txn_id": "TXN_1003", "account_code": "ACC_02", "amount": 0.00,    "currency": "INR", "channel": "CARD", "status": "FAILED"},
    {"txn_id": "TXN_1004", "account_code": "ACC_02", "amount": 7800.00, "currency": "INR", "channel": "NETBANKING", "status": "PENDING"},
    {"txn_id": "TXN_1005", "account_code": "ACC_03", "amount": 3200.00, "currency": "INR", "channel": "UPI", "status": "COMPLETED"},
    {"txn_id": "TXN_1006", "account_code": "ACC_03", "amount": -50.00,  "currency": "INR", "channel": "WALLET", "status": "FAILED"},
]

df = pd.DataFrame(data)

is_valid = (df["status"] == "COMPLETED") & (df["amount"] > 0)
df["quality_status"] = is_valid.map({True: "VALID", False: "FLAGGED"})

valid_df = df[df["quality_status"] == "VALID"]
flagged_df = df[df["quality_status"] == "FLAGGED"]

print("=== DATA QUALITY SUMMARY ===")
print(f"Total Transactions   : {len(df)}")
print(f"Valid Transactions   : {len(valid_df)} (Total INR: {valid_df['amount'].sum():.2f})")
print(f"Flagged Transactions : {len(flagged_df)}")
print("\n=== FLAGGED RECORDS FOR REVIEW ===")
print(flagged_df[["txn_id", "account_code", "amount", "channel", "status"]])