# Bank Marketing Campaign Performance & Customer Insights

## Project Overview

This project analyses a bank marketing campaign dataset to understand customer behaviour and identify factors associated with term-deposit subscriptions.

The main objective is to evaluate campaign performance, identify customer segments with higher conversion rates, and develop data-driven business recommendations.

## Project Objectives

- Understand and profile the bank marketing dataset.
- Clean and prepare data using Python.
- Perform data analysis using SQL Server.
- Explore customer characteristics and campaign performance.
- Calculate important business KPIs.
- Develop an interactive Power BI dashboard.
- Provide business recommendations based on analytical findings.

## Dataset

**Source:** [UCI Machine Learning Repository – Bank Marketing Dataset](https://archive.ics.uci.edu/dataset/222/bank+marketing)

- Records: 45,211
- Original features: 17
- Target variable: `y`
- Target values: `yes` and `no`

The dataset contains information about customers and bank marketing campaigns.

## Tools and Technologies

- **Python:** Data cleaning, preprocessing and exploratory data analysis
- **Pandas and NumPy:** Data manipulation
- **Matplotlib and Seaborn:** Data visualization
- **SQL Server:** Database management and SQL analysis
- **Power BI:** Interactive dashboard development
- **Jupyter Notebook / Google Colab:** Python development environment

## Project Workflow

1. Dataset Understanding and Data Profiling
2. Python Data Cleaning and Validation
3. SQL Server Database Creation and Analysis
4. Exploratory Data Analysis (EDA)
5. Business KPI Calculations
6. Power BI Dashboard Development
7. Business Recommendations
8. GitHub Portfolio and Documentation

## Project Files

| Project Component | File |
|---|---|
| Python – Data Profiling and Cleaning | [Bank Marketing Campaign Analytics Notebook](notebooks/Bank_Marketing_Campaign_Analytics.ipynb) |
| Python – EDA and KPI Analysis | [EDA and Business KPI Calculations Notebook](notebooks/EDA_and_Business_KPI_calculations.ipynb) |
| SQL Server Analysis | [SQL Analysis Queries](sql/Project_SQLQuery.sql) |
| Power BI Dashboard | [Bank Marketing Dashboard](powerbi/bankMarketing.pbix) |
| KPI Results | [KPI Results Excel Workbook](reports/Bank_Marketing_KPI_Results.xlsx) |
| Cleaned Dataset | [Cleaned Bank Marketing Dataset](dataset/bank_marketing_cleaned.csv) |



## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Customers | 45,211 |
| Successful Subscriptions | 5,289 |
| Unsuccessful Subscriptions | 39,922 |
| Overall Conversion Rate | 11.70% |

## Power BI Dashboard

The interactive dashboard contains three pages:

1. **Customer Insights** – Customer analysis by age group, occupation, education and marital status.
2. **Campaign Overview** – Campaign performance by contact method, previous campaign outcome, contact frequency and month.
3. **Loan Analysis** – Subscription analysis by housing loan and personal loan status.

Dashboard screenshots are available below.

![Customer Insights Dashboard](images/customer-insights.png)

![Campaign Overview Dashboard](images/campaign-overview.png)

![Loan Analysis Dashboard](images/loan-analysis.png)

## Key Business Findings

The analysis identified several customer segments and campaign characteristics associated with higher term-deposit subscription rates.

- **Age:** Customers above 65 recorded a conversion rate of 42.61%.
- **Occupation:** Students recorded a conversion rate of 28.68%.
- **Education:** Customers with tertiary education recorded a conversion rate of 15.01%.
- **Marital Status:** Single customers recorded a conversion rate of 14.95%.
- **Contact Method:** Cellular contact recorded a conversion rate of 14.92%.
- **Previous Campaign Outcome:** Customers with a successful previous campaign outcome recorded a conversion rate of 64.73%.
- **Contact Frequency:** The 1–2 Contacts group recorded a conversion rate of 14.60%.
- **Month:** March recorded a conversion rate of 51.99%.
- **Housing Loan:** Customers without a housing loan recorded a conversion rate of 16.70%.
- **Personal Loan:** Customers without a personal loan recorded a conversion rate of 12.66%.

*Note: These segment conversion rates are based on the Power BI dashboard results. Segment sizes should also be considered when interpreting high conversion rates.*

## Business Recommendations

Based on the analysis, the following recommendations are proposed:

1. **Improve Customer Targeting:** Consider targeted marketing campaigns for customer segments with higher observed conversion rates, while ensuring product suitability.
2. **Prioritise Previous Successful Campaigns:** Consider prioritising appropriate follow-ups with customers who responded positively to previous campaigns.
3. **Improve Contact Strategies:** Evaluate cellular contact and lower contact frequency to identify effective communication strategies and avoid unnecessary repeated calls.
4. **Investigate Seasonal Performance:** Study the strong March performance and test suitable campaign strategies during other months.
5. **Use Customer Segmentation:** Develop targeted marketing approaches based on age, occupation, education, marital status and loan status.

These findings show associations in the dataset and should not be interpreted as proof that any particular customer characteristic or campaign method causes a subscription.


## Project Structure

```text
Bank-Marketing-Campaign-Analysis/
├── dataset/
├── notebooks/
├── sql/
├── powerbi/
├── reports/
├── images/
└── README.md
```

## Conclusion

This project demonstrates the use of Python, SQL Server and Power BI to transform raw marketing data into meaningful business insights. It provides practical experience in data cleaning, exploratory data analysis, KPI development, dashboard creation and business recommendation development.

## Author

**Aflal Ahamed**

BSc (Hons) in Information Technology – Data Science

Sri Lanka Institute of Information Technology (SLIIT)
