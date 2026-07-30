"""
Cohort Retention Heatmap
-------------------------
Reads the CSV exported from your cohort retention SQL query
(columns: cohort_month, month_number, active_customers, total_customers, retention_rate)
and produces a heatmap image.

HOW TO EXPORT YOUR SQL RESULTS FROM pgAdmin:
1. Run your cohort retention query (Step 5) in pgAdmin.
2. In the results grid, click the download/export icon (top toolbar of Data Output panel).
3. Save it as "cohort_retention.csv" in this same folder.
4. Run this script: python cohort_heatmap.py
"""

import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

# ---- 1. Load the exported CSV ----
INPUT_FILE = "cohort_retention.csv"
df = pd.read_csv(INPUT_FILE)

# Clean up cohort_month (keep just YYYY-MM for readability on the chart)
df["cohort_month"] = pd.to_datetime(df["cohort_month"], utc=True).dt.strftime("%Y-%m")
df["month_number"] = df["month_number"].astype(int)

# ---- 2. Pivot into a cohort x month_number grid ----
pivot = df.pivot(index="cohort_month", columns="month_number", values="retention_rate")

# ---- 3. Plot the heatmap ----
plt.figure(figsize=(14, 9))
sns.heatmap(
    pivot,
    annot=True,
    fmt=".0f",
    cmap="YlGnBu",
    cbar_kws={"label": "Retention Rate (%)"},
    linewidths=0.5,
)
plt.title("Customer Retention by Monthly Cohort", fontsize=14, weight="bold")
plt.xlabel("Months Since First Purchase")
plt.ylabel("Cohort (First Purchase Month)")
plt.tight_layout()

# ---- 4. Save output ----
plt.savefig("cohort_heatmap.png", dpi=200)
print("Saved cohort_heatmap.png")

# ---- 5. Quick summary stats for your README ----
month0 = pivot[0].mean() if 0 in pivot.columns else None
month1 = pivot[1].mean() if 1 in pivot.columns else None
print(f"\nAverage Month 0 retention (should be ~100%): {month0:.1f}%")
if month1 is not None:
    print(f"Average Month 1 retention (customers returning): {month1:.1f}%")
