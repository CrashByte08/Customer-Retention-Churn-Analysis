# Customer Retention & Churn Analysis

## Project Overview

Customer retention is an important business challenge for subscription-based companies. Understanding why customers leave can help businesses identify at-risk customer segments and develop more effective retention strategies.

This project analyses customer churn patterns using the IBM Telco Customer Churn dataset. It combines Python-based data analysis, PostgreSQL queries and an interactive Power BI dashboard to explore customer behaviour, service usage, contract types and billing patterns.

## Business Objectives

- Measure overall customer churn and retention.
- Identify customer segments with higher churn rates.
- Analyse the relationship between contract types and customer churn.
- Explore churn patterns across tenure groups and payment methods.
- Examine how service subscriptions and monthly charges relate to churn.
- Present actionable retention insights through an interactive dashboard.

## Dataset

**Source:** [IBM Telco Customer Churn Dataset](https://github.com/IBM/telco-customer-churn-on-icp4d)

The dataset contains 7,043 customer records and 21 original columns, covering customer demographics, subscribed services, contract details, billing information and churn status.

The raw dataset is not included in this repository. Please obtain it from the original source and place it in `data/raw/` before running the notebooks.

## Project Workflow

### 1. Data Understanding
- Examined dataset dimensions, data types and statistical summaries.
- Analysed missing values and duplicate records.
- Explored the initial distribution of customer churn.

### 2. Data Cleaning & Exploratory Analysis
- Standardised column names.
- Converted total charges into a numeric format.
- Handled blank total-charge values after validation.
- Created tenure groups and a numerical churn indicator.
- Explored churn patterns across contracts, payment methods and customer characteristics.

### 3. Customer Segmentation & Business Analysis
- Calculated customer retention and churn KPIs.
- Compared churn across contract and tenure groups.
- Analysed payment methods and internet services.
- Examined support-service subscriptions and monthly charge bands.
- Identified customer segments that could be prioritised for retention analysis.

### 4. SQL Business Analysis
Used PostgreSQL to perform basic and advanced business analysis, including:
- Overall churn and retention calculations.
- Churn analysis by contract, tenure and payment method.
- Service-combination analysis.
- Customer segment comparisons.
- Ranking and aggregation using SQL functions and CTEs.

### 5. Power BI Dashboard
Developed a two-page interactive dashboard:

**Customer Churn Overview**
- Total customers and churned customers.
- Churn and retention rates.
- Churn patterns by contract, tenure, payment method and internet service.
- Interactive slicers for customer exploration.

**Customer Segmentation**
- Customer churn across support services.
- Monthly charges by churn status.
- Contract and tenure segmentation matrix.
- Customer-level details for further exploration.

## Key Project Metrics

The analysis uses the following core metrics:

- Total customers
- Churned customers
- Retained customers
- Overall churn rate
- Retention rate
- Average customer tenure
- Average monthly charges

## Dashboard Preview

### Customer Churn Overview

![Customer Churn Overview](reports/screenshots/customer_churn_overview.png)

### Customer Segmentation

![Customer Segmentation](reports/screenshots/customer_segmentation.png)

## Repository Structure

```text
Customer-Retention-Churn-Analysis/
│
├── data/
│   ├── raw/                  # Original dataset
│   └── processed/            # Cleaned data and analysis outputs
│
├── notebooks/
│   ├── 01_customer_data_understanding.ipynb
│   ├── 02_data_cleaning_eda.ipynb
│   └── 03_customer_segmentation_business_analysis.ipynb
│
├── sql/
│   ├── 01_basic_churn_analysis.sql
│   └── 02_advanced_churn_analysis.sql
│
├── dashboards/
│   ├── Customer_Retention_Churn_Dashboard.pbix
│   └── Customer_Retention_Churn_Dashboard.pdf
│
├── reports/
│   ├── screenshots/
│   └── sql_exports/
│
├── .gitignore
├── README.md
└── requirements.txt
```

## How to Run

1. Clone this repository.
2. Download the dataset from the IBM source linked above.
3. Place the original CSV in `data/raw/`.
4. Create and activate a Python virtual environment.
5. Install the required dependencies:

```bash
pip install -r requirements.txt
```

6. Open the notebooks in Jupyter Notebook or VS Code and run them in sequence.
7. Execute the SQL scripts in PostgreSQL after importing the cleaned dataset.
8. Open the Power BI file to explore the interactive dashboard.

## Analytical Considerations

- Churn patterns represent associations in the available dataset; they do not establish causation.
- Monthly charges associated with churned accounts are not equivalent to verified realised revenue loss.
- Customer segmentation is intended to support further investigation and retention planning.

## Author

Mechanical Engineer | Data Analytics | Python, SQL & Power BI
