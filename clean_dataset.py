import pandas as pd

df = pd.read_csv("Dataset.csv")

# 1. Consistent column names
df.columns = (df.columns.str.lower().str.replace(r"[()]", "", regex=True)
              .str.strip().str.replace(" ", "_"))

# 2. Merge labels that mean the same frequency
df["frequency_of_purchases"] = df["frequency_of_purchases"].replace(
    {"Bi-Weekly": "Fortnightly", "Every 3 Months": "Quarterly"})

# 3. Flag missing ratings, then fill with the median for that item
df["rating_was_missing"] = df["review_rating"].isna()
df["review_rating"] = df["review_rating"].fillna(
    df.groupby("item_purchased")["review_rating"].transform("median"))

# 4. Drop the promo column only if it duplicates the discount column
if (df["discount_applied"] == df["promo_code_used"]).all():
    df = df.drop(columns="promo_code_used")

assert df.isna().sum().sum() == 0 and df["customer_id"].is_unique
df.to_csv("Dataset_cleaned.csv", index=False)
