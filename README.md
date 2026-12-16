# Supermarket Sales Analysis

An end-to-end sales analysis project using **Python, SQL (PostgreSQL), and Power BI** to explore transaction performance, product categories, customer segments, payment preferences, and profitability.

## Project overview

This project analyzes a supermarket transaction dataset containing **1,000 records and 17 columns**. It combines:
- **Python / Jupyter Notebook** for data inspection, cleaning, exploratory analysis, and visualizations.
- **PostgreSQL** for business-focused analysis using aggregation, ranking, date/time functions, and window functions.
- **Power BI** for an interactive business intelligence dashboard.

> Dataset note: The CSV included in this repository is the dataset used for this analysis. Its original external source and licensing terms have not been independently verified. If you know the original source, add its name and link here before publishing.

## Business questions

The analysis is organized around these questions:

1. Which branch and city generate the highest sales?
2. Which product lines contribute most to sales and gross income?
3. How do Member and Normal customer segments compare?
4. Which payment methods are most frequently used?
5. How do sales and gross income vary by gender, date, and time?
6. Which branches lead within each product line?
7. How do average transaction values and customer ratings differ across segments?

## Tools and technologies

- Python 3
- pandas, NumPy, Matplotlib, Seaborn
- Jupyter Notebook
- PostgreSQL
- Power BI Desktop

## Repository structure

```text
Supermarket-Sales-Analysis/
├── data/
│   └── supermarket_sales.csv
├── notebooks/
│   └── supermarket_sales_analysis.ipynb
├── sql/
│   └── supermarket_sales_analysis.sql
├── powerbi/
│   └── Supermarket-Sales-Dashboard.pbix
├── images/
│   └── (add dashboard screenshots here)
├── .gitignore
├── LICENSE
├── requirements.txt
└── README.md
```

## Dataset

The dataset has **1,000 rows and 17 columns**.

| Field | Description |
|---|---|
| Invoice ID | Unique transaction identifier |
| Branch | Store branch label |
| City | City associated with the branch |
| Customer type | Member or Normal |
| Gender | Customer gender category in the source data |
| Product line | Product category |
| Unit price | Unit price of the item |
| Quantity | Quantity purchased |
| Tax 5% | Tax amount recorded for the transaction |
| Sales | Transaction sales amount |
| Date | Transaction date |
| Time | Transaction time |
| Payment | Payment method |
| cogs | Cost of goods sold |
| gross margin percentage | Gross margin percentage recorded in the data |
| gross income | Gross income recorded for the transaction |
| Rating | Customer rating |

## Key figures in the supplied dataset

The following figures are calculated directly from `data/supermarket_sales.csv`:

| Metric | Value |
|---|---:|
| Transactions | 1,000 |
| Total sales | 322,966.75 |
| Total gross income | 15,379.37 |
| Total quantity sold | 5,510 |
| Average transaction sales | 322.97 |
| Average rating | 6.97 |
| Duplicate rows | 0 |
| Missing values | 0 |

### Initial observations

- **Giza** is the highest-sales branch in the supplied data, with sales of approximately **110,568.71**.
- **Naypyitaw** is the highest-sales city, also with sales of approximately **110,568.71**.
- **Food and beverages** is the highest-revenue product line, at approximately **56,144.84**.
- **Members** account for approximately **189,694.76** in sales, compared with **133,271.98** for Normal customers.
- **Ewallet** and **Cash** are the two most-used payment methods by transaction count (345 and 344 respectively).

These are descriptive findings from the included CSV; they do not establish causation.

## How to run the Python analysis

1. Install Python 3.
2. Clone or download this repository.
3. From the repository root, install the dependencies:

   ```bash
   pip install -r requirements.txt
   ```

4. Launch Jupyter:

   ```bash
   jupyter notebook
   ```

5. Open `notebooks/supermarket_sales_analysis.ipynb` and run the cells from top to bottom.

## How to run the SQL analysis

1. Create a PostgreSQL database.
2. Import `data/supermarket_sales.csv` into a table named `sales`.
3. Preserve the source column names, including spaces and capitalization, because the SQL script uses quoted identifiers.
4. Open `sql/supermarket_sales_analysis.sql` in pgAdmin or another PostgreSQL client and execute the queries.

The SQL file includes transaction, branch, product, customer, payment, profitability, and time-based analysis.

## Power BI dashboard

Open `powerbi/Supermarket-Sales-Dashboard.pbix` using Power BI Desktop. If Power BI prompts you to locate the source data, select `data/supermarket_sales.csv` and update the data source path as needed.

To showcase the dashboard on GitHub, export one or more dashboard pages as images and place them in the `images/` folder. Then add them below:

<!-- Replace the paths below after adding your screenshots. -->
<!-- ![Dashboard overview](images/dashboard-overview.png) -->

## Notes before publishing

- Confirm the dataset's original source and usage license before making the CSV public.
- Review the Power BI report for personal information or confidential connection details.
- Do not commit database passwords, API keys, connection strings, or other credentials.
- The notebook uses environment variables for an optional PostgreSQL connection; no password is stored in the notebook.

## Author

**Abhishek Kumar**  
Add your LinkedIn and portfolio links here.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE). This license applies to the project files authored for this repository; it does not override any separate rights or license terms applying to the dataset.
