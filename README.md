# Olist E-Commerce: End-to-End Analysis

## Business Problem
An online marketplace is growing, but customers complain about late
deliveries. What drives sales, and does late delivery hurt customer
happiness?

## Dataset
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
(Kaggle): about 100,000 orders from 2016 to 2018, split across several
connected tables. The raw files are not stored here because of their size.
Revenue means item prices on delivered orders, in Brazilian reais (R$),
and does not include shipping.

## Tools Used
- **Python** (pandas, matplotlib): cleaning, table joins and analysis
- **SQL** (SQLite): business queries with JOINs, CTEs and CASE WHEN
- **Power BI**: interactive dashboard
- **GitHub**: version control

## Dashboard
![Dashboard](OLIST-DASHBOARD.png)

## Key Findings
1. **Late delivery hurts ratings.** On-time orders average **4.29 stars**
   and late orders **2.27 stars**, a gap of about 2 stars. About **6.8%**
   of orders arrived late.
2. **Even a small delay costs a full star.** Orders 1-3 days late average
   3.29 stars. Orders 8 or more days late average 1.70.
3. **Revenue grew about 8 times** from January 2017 to January 2018 and
   peaked in **November 2017** at about R$1.0 million.
4. **Sao Paulo (SP) is the biggest market**, with about 42% of delivered
   orders and R$5.1M of revenue. It also has the fastest delivery
   (8.3 days) and a 4.25 average rating.
5. **A broken promise hurts more than a long wait.** The slowest states
   (AL, PA, MA, SE, CE) wait 21-24 days but still rate about 3.8-3.9 stars.
6. **Only 3.0% of customers ordered more than once.** Customers whose
   first order was late came back at 2.47%, versus 3.04% for on-time
   first orders, about 19% lower.
7. **The top 10% of customers bring 41% of revenue.** They spend R$582 on
   average, versus R$47 for the bottom 50%.

## Charts

### Average Review Score by Delivery Delay
![Review by delay](review_by_delay.png)

**Takeaway:** Even 1-3 days late drops ratings by a full star. Orders 8+ days late average just 1.70 stars.

### Monthly Revenue
![Monthly revenue](monthly_revenue.png)

**Takeaway:** Revenue grew steadily through 2017 and peaked in November 2017.

### Share of Revenue by Customer Tier
![Revenue by tier](revenue_by_tier.png)

**Takeaway:** The top 10% of customers bring 41% of revenue, while the bottom 50% bring only 16.7%.

## Customer Value Tiers (My Own Addition)
Because 97% of customers bought only once, a segmentation by purchase
frequency would have been almost empty. I changed the plan and grouped
customers by total spend instead:

| Tier | Customers | Avg spend | Share of revenue |
|---|---|---|---|
| Top 10% | 9,335 | R$582 | 41.1% |
| Middle 40% | 37,340 | R$149 | 42.2% |
| Bottom 50% | 46,675 | R$47 | 16.7% |

## Recommendations
1. **Keep delivery promises, not just speed.** Review scores drop sharply
   as soon as an order is late, so set realistic estimated delivery dates,
   especially in far-away states.
2. **Monitor orders at risk of lateness early** and tell the customer
   before the promised date passes.
3. **Protect the top 10% of customers**, who bring 41% of revenue, with
   priority support and faster shipping.
4. **Work on repeat purchases.** With only 3% of customers returning, even a
   small increase would matter. Late delivery is one factor, but the data
   shows it is not the main reason customers do not return.

## Limitations
- The data shows that late delivery goes together with lower ratings and
  lower repeat buying. It does not prove that lateness is the only cause.
- Customers with a recent first order had little time to come back.
- Revenue excludes shipping costs, and about 0.7% of delivered orders
  have no review score.

## Project Files
| File | What it is |
|---|---|
| `cleaning_01.ipynb` | Python cleaning and analysis notebook |
| `olist_queries.sql` | SQL queries |
| `OLIST-DASHBOARD.png` | Dashboard screenshot |
| `review_by_delay.png`, `monthly_revenue.png`, `revenue_by_tier.png` | Charts |

## How to Run
1. Download the dataset from the Kaggle link above and put the CSV files in
   one folder with `cleaning_01.ipynb`.
2. Open the notebook in Jupyter and run the cells from top to bottom.
