# E-commerce Sales & Business Performance Analytics

An end-to-end e-commerce analytics case study using the **Brazilian Olist marketplace dataset (2016–2018)**. This project demonstrates data understanding, data quality assessment, data cleaning, SQL analysis, and business insight generation using Python, Pandas, and SQLite.

**Live Interactive Dashboard:** [Explore the E-commerce Analytics Dashboard](https://olist-brazil-data-atlas.lovable.app/)

**GitHub Repository:** [E-commerce Sales Analytics](https://github.com/NeelaRuthvik/ecommerce-sales-analytics)

> **Dataset note:** This project uses the public Olist Brazilian e-commerce dataset. It is not Flipkart data. The analysis is designed as a transferable marketplace analytics case study.

## Project Objectives

- Understand order, customer, seller, product, payment, and review data.
- Assess missing values, duplicates, inconsistent formats, and data quality issues.
- Clean and prepare datasets while preserving valid business relationships.
- Build a SQLite database for structured analysis.
- Use SQL to evaluate revenue, sales trends, product categories, sellers, payments, delivery, customer behaviour, geography, reviews, and cancellations.
- Translate query outputs into practical business recommendations.
- Present key business metrics and insights through an interactive dashboard.

## Technology Stack

- **Python:** Data loading, profiling, cleaning, and reporting
- **Pandas / NumPy:** Data manipulation and analysis
- **SQLite:** Relational data storage and SQL analysis
- **Jupyter Notebook:** Exploratory analysis and documentation
- **SQL:** Business analysis and KPI calculations
- **Lovable:** Interactive dashboard development and publishing
- **Git / GitHub:** Version control and project presentation

## Project Structure

```text
ecommerce-sales-analytics/
│
├── data/
│   └── cleaned/                  # Cleaned datasets
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_quality_assessment.ipynb
│   ├── Data Cleaning.ipynb
│   └── sql_analysis.ipynb
│
├── sql/                          # 12 SQLite analysis queries
│
├── reports/                      # Quality reports and SQL result CSVs
│
├── .gitignore
├── README.md
└── requirements.txt
```

**Note:** Original raw datasets and the generated SQLite database are excluded from the GitHub repository to avoid uploading large files. Download the original Olist dataset separately and recreate the database by following the project notebooks.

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

The SQL result CSVs are stored in the `reports/` directory.

## Interactive Dashboard

The project includes a published interactive dashboard built using Lovable.

**[Open the Live E-commerce Analytics Dashboard](https://olist-brazil-data-atlas.lovable.app/)**

The dashboard presents key business performance metrics and visual insights from the Olist dataset, helping users explore sales performance, customer behaviour, product categories, payment patterns, delivery performance, and other business indicators.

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

Revenue is calculated as item price plus freight from the order-items table. It should not be confused with payment transaction totals or net profit.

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

1. Clone the repository:

```bash
git clone https://github.com/NeelaRuthvik/ecommerce-sales-analytics.git
cd ecommerce-sales-analytics
```

2. Create and activate a Python virtual environment:

```bash
python -m venv .venv
```

Windows CMD:

```cmd
.venv\Scripts\activate
```

3. Install dependencies:

```bash
pip install -r requirements.txt
```

4. Download the original Olist Brazilian e-commerce dataset and place its CSV files in `data/raw/`.

5. Run the notebooks in order:

- `01_data_understanding.ipynb`
- `02_data_quality_assessment.ipynb`
- `Data Cleaning.ipynb`
- `sql_analysis.ipynb`

6. Create or open the SQLite database by following the database setup and export steps in the notebooks.

7. Run the SQL scripts in the `sql/` directory using SQLite or an SQLite-compatible tool.

8. Review the generated query results in the `reports/` directory.

**Note:** The published dashboard can be explored directly without running the Python notebooks locally.

## Limitations

- The dataset represents historical Brazilian marketplace activity from 2016–2018, not current marketplace performance.
- Revenue in this project is defined as item price plus freight; it is not net profit or necessarily equal to payment totals.
- Delivery metrics use only delivered orders with non-null purchase, delivery, and estimated-delivery dates.
- SQL outputs depend on the filters and joins in each query. Interpret each metric using its stated population.
- The project is analytical and observational; recommendations require further validation before implementation.

## Future Improvements

- Add seller-level and state-level delivery diagnostics.
- Add cohort retention and repeat-purchase trend analysis.
- Add automated data validation tests.
- Expand the dashboard with additional drill-downs and interactive filters.
- Improve dashboard performance and documentation.

## Author

Built as a portfolio project to demonstrate practical skills in data analytics, Python, SQL, data cleaning, exploratory analysis, business analysis, and dashboard development.
