# E-commerce Sales & Business Performance Analytics

An end-to-end e-commerce analytics case study using the **Brazilian Olist marketplace dataset (2016–2018)**. The project demonstrates data understanding, data quality assessment, cleaning, SQL analysis, and business insight generation using Python, Pandas, and SQLite.

> **Dataset note:** This is the public Olist Brazilian e-commerce dataset. It is not Flipkart data. The analysis is designed as a transferable marketplace analytics case study.

## Project Objectives

- Understand order, customer, seller, product, payment, and review data.
- Assess missing values, duplicates, inconsistent formats, and data quality issues.
- Clean and prepare datasets while preserving valid business relationships.
- Build a SQLite database for structured analysis.
- Use SQL to evaluate revenue, sales trends, product categories, sellers, payments, delivery, customer behaviour, geography, reviews, and cancellations.
- Translate query outputs into practical business recommendations.

## Technology Stack

- **Python:** data loading, profiling, cleaning, and reporting
- **Pandas / NumPy:** data manipulation
- **SQLite:** relational data storage and SQL analysis
- **Jupyter Notebook:** exploratory analysis and documentation
- **Git / GitHub:** version control and project presentation
- **Lovable:** planned interactive dashboard interface

## Project Structure

```text
ecommerce-sales-analytics/
├── data/
│   ├── raw/                 # Original Olist CSV files
│   └── cleaned/             # Cleaned datasets
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_quality_assessment.ipynb
│   └── data cleaning.ipynb
├── sql/                     # 12 SQLite analysis queries
├── reports/                 # Quality reports and SQL result CSVs
├── ecommerce_analytics.db   # SQLite database
├── README.md
└── requirements.txt
```

## Data Preparation

The project works with nine Olist source tables:

- Customers
- Orders
- Order items
- Payments
- Reviews
- Products
- Sellers
- Geolocation
- Product category translation

The cleaning workflow includes:
- Parsing order-related date/time fields.
- Converting numeric fields to appropriate types.
- Removing exact duplicate geolocation rows.
- Reviewing missing values and retaining them where appropriate.
- Flagging suspicious values such as negative prices/freight, zero weights, and invalid payment/installment values rather than silently changing business data.
- Preserving legitimate one-to-many relationships, such as multiple items or payment records per order.

The cleaned datasets contain **1,289,091 rows in total across the nine tables**.

## SQL Analysis

Twelve SQLite-compatible queries were developed:

1. Overall business KPIs
2. Monthly sales analysis
3. Top product categories
4. Top sellers
5. Payment method analysis
6. Delivery performance
7. Customer behaviour segmentation
8. State-wise sales analysis
9. Customer review distribution
10. Category-level review analysis
11. Order status analysis
12. Monthly cancellation analysis

The SQL result CSVs are stored in `reports/`.

## Key Business Findings

### Overall performance

| KPI | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Unique customers | 96,096 |
| Sellers | 3,095 |
| Products | 32,951 |
| Product revenue | R$13,591,643.70 |
| Freight revenue | R$2,251,909.54 |
| Total item + freight revenue | **R$15,843,553.24** |
| Average order value | R$160.58 |

Revenue is calculated as item price plus freight from the order-items table. It should not be confused with payment transaction totals.

### Sales and product categories

- November 2017 was the highest-revenue month in the monthly sales output, at **R$1,179,143.77**.
- Health & Beauty led the reported top-category table with **R$1,412,089.53** in item-plus-freight revenue.
- Watches & Gifts generated **R$1,264,333.12**.
- Bed Bath & Table had the highest order count among the listed categories, with **9,272 orders**.

### Geography

- São Paulo (SP) led state-level delivered sales with **R$5,769,703.15**.
- Rio de Janeiro (RJ) followed with **R$2,055,401.57**.
- Minas Gerais (MG) ranked third with **R$1,818,891.67**.

### Payments

- Credit cards represented **78.34%** of payment value.
- Boleto represented **17.92%**.
- The average number of credit-card installments was **3.51**.

### Delivery

For 96,470 delivered orders with the required delivery dates:
- Average delivery time: **12.56 days**.
- Average days earlier than estimated: **11.18 days**.
- Late deliveries: **7,826**.
- On-time or early deliveries: **88,644** (**91.89%** of the valid-date delivery subset).

Eight delivered orders were not included in this delivery calculation because at least one required date was missing.

### Customer behaviour

The customer segmentation output shows:
- One-time customers: **90,557**
- Repeat customers: **2,754**
- Loyal customers: **47**

This indicates a substantial opportunity to investigate repeat-purchase behaviour and customer retention.

### Reviews

- Five-star reviews: **57.78%**
- Four-star reviews: **19.29%**
- One-star reviews: **11.51%**

Office Furniture had the lowest average review score among the categories in the category-review output, at **3.49**. This is a signal for further investigation, not proof of a specific cause.

## Business Recommendations

1. **Improve retention:** Analyse one-time customer cohorts and test post-purchase communication, relevant recommendations, and repeat-purchase incentives.
2. **Investigate late deliveries:** Break down late orders by seller, customer state, freight value, and purchase period to identify operational causes.
3. **Review low-scoring categories:** Investigate products and sellers in categories with lower average review scores, particularly Office Furniture.
4. **Protect high-performing categories:** Monitor availability, seller concentration, and customer satisfaction in high-revenue categories such as Health & Beauty.
5. **Use regional segmentation:** São Paulo is the largest revenue market in the supplied state analysis; compare customer density, order value, and delivery performance across states.
6. **Support payment preferences:** Credit cards dominate payment value. Review installment patterns and payment conversion alongside other payment methods.

## How to Run

1. Clone or download this repository.
2. Install dependencies:

```bash
pip install -r requirements.txt
```

3. Place the original Olist CSV files in `data/raw/`.
4. Run the notebooks in order:
   - `01_data_understanding.ipynb`
   - `02_data_quality_assessment.ipynb`
   - `data cleaning.ipynb`
5. Create or open `ecommerce_analytics.db`.
6. Run the SQL scripts in `sql/` using SQLite or SQLite Lab.
7. Save query exports in `reports/`.

## Limitations

- The dataset represents historical Brazilian marketplace activity from 2016–2018, not current marketplace performance.
- Revenue in this project is defined as item price plus freight; it is not net profit or necessarily equal to payment totals.
- Delivery metrics use only delivered orders with non-null purchase, delivery, and estimated-delivery dates.
- SQL outputs depend on the filters and joins in each query. Interpret each metric using its stated population.
- The project is analytical and observational; recommendations require further validation before implementation.

## Future Improvements

- Build an interactive dashboard in Lovable.
- Add seller-level and state-level delivery diagnostics.
- Add cohort retention and repeat-purchase trend analysis.
- Add automated data validation tests.
- Publish a hosted dashboard and document the deployment process.

## Author

Built as a portfolio project to demonstrate practical skills in data analytics, Python, SQL, data cleaning, exploratory analysis, and business storytelling.
