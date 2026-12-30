# Run after clean_dataset.py. Makes the features and a SQLite database.
import sqlite3
import pandas as pd

df = pd.read_csv("Dataset_cleaned.csv")

# Value = past purchases x current order value (a rough estimate of total spend)
df["est_value"] = df["previous_purchases"] * df["purchase_amount_usd"]
df["value_tier"] = pd.qcut(df["est_value"], 3, labels=["Low", "Mid", "High"]).astype(str)

# Discount dependency: 0 if no discount; otherwise higher when history is short
disc = (df["discount_applied"] == "Yes").astype(int)
df["dependency_score"] = (disc * (1 - df["previous_purchases"] / 50)).round(2)

# Satisfied = a real (not filled-in) rating of 4 or more
df["satisfied"] = ((df["review_rating"] >= 4) & ~df["rating_was_missing"]).astype(int)

# Two competing loyalty definitions
df["loyal_a"] = (df["previous_purchases"] >= 38).astype(int)   # long history (about top 25%)
df["loyal_b"] = ((df["previous_purchases"] >= 25) &
                 df["frequency_of_purchases"].isin(["Weekly", "Fortnightly", "Monthly"])).astype(int)

with sqlite3.connect("brand.db") as con:
    df.to_sql("customers", con, index=False, if_exists="replace")
