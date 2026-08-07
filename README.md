# Decoding Customer Value: A SQL-Driven Retention Strategy

A complete customer intelligence project for a direct-to-consumer fashion brand. The analysis builds customer loyalty segmentation from scratch using only transactional and behavioral data — no timestamps, no pre-built loyalty scores — and produces a data-backed retention playbook.

---

## What to Review First

For a quick hiring review, start here:

| Artifact | Why It Matters |
|---|---|
| [`deliverables/summary.pdf`](deliverables/summary.pdf) | Executive summary of the business problem, findings, and recommendation |
| [`deliverables/retention_playbook.pdf`](deliverables/retention_playbook.pdf) | Full retention strategy with rollout plan, metrics, and trade-offs |
| [`sql/schema_and_queries.sql`](sql/schema_and_queries.sql) | SQL segmentation logic and business analysis queries |
| [`python/eda_and_feature_engineering.ipynb`](python/eda_and_feature_engineering.ipynb) | Data cleaning, EDA, and engineered loyalty features |
| [`powerbi/founder_dashboard.pdf`](powerbi/founder_dashboard.pdf) | Static preview of the Power BI dashboard |

---

## The Business Question

> Is the brand successfully building a loyal customer base, or is it reliant on continuous promotional activity?

Across 3,900 customers, the data revealed that only **7.9% qualify as truly loyal**, **43% of all purchases depend on discounts**, and **long-tenure customers show no decline in discount usage over time**. The brand is operating a subsidised customer base, not a loyal one.

---

## Project Structure

```
Decoding-Customer-Value-using-SQL-Driven-Retention-Strategy/
│
├── data/         → raw dataset + engineered features
├── python/       → cleaning, EDA, feature engineering
├── sql/          → 5 segmentation queries + outputs
├── powerbi/      → 4-panel founder dashboard
├── problemstatement/ → original case prompt and dataset copy
└── deliverables/ → retention playbook + executive summary
```

---

## Tools Used

| Tool | Purpose |
|---|---|
| **Python (pandas, numpy)** | Data cleaning, feature engineering |
| **Jupyter Notebook** | Exploratory data analysis |
| **MySQL** | Customer segmentation queries |
| **Power BI** | Founder-facing 4-panel dashboard |
| **LaTeX** | Professional report formatting |

---

## Methodology

### 1. Data Preparation (Python)
- Cleaned 3,900 customer records, merged duplicate categories
- Dropped `Promo Code Used` after finding it identical to `Discount Applied`
- Filled missing `Review Rating` values with median

### 2. Feature Engineering
Engineered six customer-level metrics, each grounded in a business question:

| Feature | What It Captures |
|---|---|
| `promo_dependency` | Whether the customer used a discount |
| `frequency_score` | Numeric ranking of purchase cadence |
| `value_tier` | Low / Medium / High spend tier |
| `purchase_history_tier` | Low / Medium / High tenure tier |
| `satisfaction_flag` | Review rating ≥ 4.0 |
| `loyal_defA`, `loyal_defB` | Two competing loyalty definitions |

### 3. Loyalty Definition — Tested Two, Chose One

| Definition | Logic | Customers | Avg Spend |
|---|---|---|---|
| **A — Behavior-Based** | High history + No discount | 713 | $60.51 |
| **B — Engagement-Based** | High frequency + High spend + No discount | 309 | **$87.39** |

Definition A loyal customers spent almost the same as non-loyal customers ($60.51 vs $59.60), making it a weak separator. Definition B identifies a genuinely premium segment that spends 46% above average. **Definition B was adopted for all downstream analysis.**

### 4. Segmentation (SQL)
Built five mutually exclusive customer segments with traceable variable combinations:

| Segment | Customers | Avg Spend | Discount Use |
|---|---|---|---|
| Truly Loyal | 309 | $87.39 | 0% |
| Moderately Loyal | 616 | $56.30 | 0% |
| Discount Veteran | 576 | $59.41 | 100% |
| Discount Hunter | 516 | $59.59 | 100% |
| Casual Buyer | 1,883 | $56.52 | 31% |

### 5. Dashboard (Power BI)
A four-panel founder dashboard designed for non-technical readers:
- **Customer Pyramid** — distribution of segments
- **Spend vs Discount Dependency** — combo chart showing the divergence
- **Geographic Map** — state-level spend and discount patterns
- **Category Funnel** — entry-point vs retention categories

### 6. Retention Playbook
A three-phase Promotional Sunset Plan plus an Ideal Customer Profile, with explicit trigger behaviours, rollout timelines, success metrics, and trade-offs for each phase.

---

## Key Findings

1. **Tenure does not graduate customers off discounts.** Moderately Loyal and Discount Veteran customers have nearly identical purchase histories (41.9 vs 42.1) but opposite discount behaviours. The brand is not auto-converting long-term customers — it must do so deliberately.

2. **Loyalty predicts spend better than tenure.** Truly Loyal customers spend 55% above the brand average despite having shorter histories than Moderately Loyal customers.

3. **Six states show organic brand pull.** Arizona, Virginia, Michigan, Tennessee, Rhode Island, and Texas combine above-average spend with below-average discount dependency.

4. **No category-based acquisition funnel exists.** Customers don't graduate from one category to another over time — they stick with what they like.

---

## Strategic Recommendation

A 12-month, three-phase plan:
- **Phase 1 (Months 1–3):** Sunset discounts for Discount Veterans
- **Phase 2 (Months 4–6):** Convert Discount Hunter flat discounts into conditional offers
- **Phase 3 (Months 7–12):** Engage Casual Buyers through non-price levers

**12-month targets:** discount rate ≤30%, truly loyal share ≥12%, avg spend ≥$65.

Full reasoning, trigger conditions, rollout details, and trade-offs are in [`deliverables/retention_playbook.pdf`](deliverables/retention_playbook.pdf).

---

## How to Reproduce

```bash
# 1. Clone the repo
git clone https://github.com/Arpitgupta07/Decoding-Customer-Value-using-SQL-Driven-Retention-Strategy.git
cd Decoding-Customer-Value-using-SQL-Driven-Retention-Strategy

# 2. Install Python dependencies
pip install -r requirements.txt

# 3. Run the notebook
jupyter notebook python/eda_and_feature_engineering.ipynb

# 4. Load engineered CSV into MySQL and run sql/schema_and_queries.sql

# 5. Open powerbi/founder_dashboard.pbix in Power BI Desktop
```

The SQL outputs used for the analysis are also saved in [`sql/query_outputs`](sql/query_outputs), so reviewers can inspect the results without rerunning MySQL.

---

## Acknowledgements

Project brief by the Consulting & Analytics Club, IIT Guwahati.

---

## Author

**Arpit Gupta**
