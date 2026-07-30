# 📊 Customer Cohort & Retention Analysis

An end-to-end data analysis project using **SQL (PostgreSQL)** and **Python (Pandas, Seaborn)** to calculate customer cohort retention, analyze churn behavior, and visualize lifecycle drop-off rates via a heatmap matrix.

---

## 📌 Business Problem

Customer acquisition is costly, making long-term retention critical for sustainable revenue growth. This project addresses key business questions:
1. **At what stage in the customer lifecycle does churn peak?**
2. **What percentage of customers return to make a repeat purchase in Month 1?**
3. **How consistent is retention across different monthly cohorts?**

---

## Tech Stack & Methodology

* **Database & Querying:** PostgreSQL / pgAdmin 4
  * Utilized **Common Table Expressions (CTEs)** and date truncation (`DATE_TRUNC`) to group users by first-purchase cohort.
  * Extracted elapsed monthly intervals using date arithmetic (`EXTRACT`) to build a relative retention timeline.
* **Data Visualization & Analytics:** Python (Pandas, Seaborn, Matplotlib)
  * Transformed relational query results into a retention matrix using `df.pivot()`.
  * Standardized timezone offsets using UTC conversion (`pd.to_datetime(..., utc=True)`).
  * Generated an intuitive heatmap image (`cohort_heatmap.png`) for executive reporting.

---

##  Key Findings & Insights

* **Month 1 Drop-off:** Across all cohorts, customer retention averages **20.6% in Month 1** (a ~79.4% initial churn rate following Month 0).
* **Retention Stability:** Customer engagement stabilizes after Month 2, indicating that customers who survive the initial 30–60 day window demonstrate significantly higher long-term brand loyalty.
* **Strategic Recommendation:** Focus marketing and re-engagement efforts (e.g., targeted email onboarding, post-purchase discounts, product recommendations) within the first 14 to 30 days following a customer's initial transaction to mitigate initial drop-off.

---

## Cohort Retention Heatmap

![Cohort Retention Heatmap](cohort_heatmap.png)

---

## Repository Structure

```text
├── schema.sql           # Table definitions and schema setup
├── analysis.sql         # SQL queries for cohort aggregation and metrics
├── cohort_heatmap.py    # Python script for pivot aggregation & chart generation
├── cohort_heatmap.png   # Output heatmap image
└── README.md            # Project documentation