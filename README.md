# Customer Retention Analysis

## Project Overview

This project explores customer purchasing behaviour using the Olist Brazilian E-Commerce Public Dataset (2016–2018).

The analysis focuses on understanding customer retention, identifying repeat purchasing patterns, evaluating customer value and examining differences in delivery experience between repeat and one-time customers.

Using SQL and Power BI, I prepared and analysed the data to identify key patterns and highlight opportunities for improving customer retention.

## Business Problem

The business attracts a large number of customers but needs to understand how many return to make additional purchases.

The objective of this analysis was to identify repeat customers, understand their purchasing behaviour and provide insights that could support better customer retention and marketing decisions.

## Dataset

- **Source:** [Olist Brazilian E-Commerce Dataset – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Period:** 2016–2018
- **Tables used:** Customers, Orders, Payments, Order Items, Products and Product Category Translation.

## Tools Used

| Tool | Purpose |
|---|---|
| SQL (SQLite) | Data cleaning, preparation and validation |
| Power BI | Data modelling, analysis and visualisation |
| DAX | Calculated measures and customer metrics |
| GitHub | Project documentation and version control |

## Approach

The project was completed in four main stages:

1. **Data Preparation:** Used SQL to inspect the tables, check duplicates and missing values, clean relevant fields and prepare the datasets for analysis.
2. **Data Modelling:** Connected the prepared tables in Power BI using their relevant keys. The `customer_unique_id` field was used to identify individual customers across multiple orders.
3. **Data Analysis:** Created DAX measures to examine customer retention, repeat purchases, revenue, purchasing intervals, delivery time and freight value.
4. **Visualisation:** Developed an interactive Power BI dashboard with key metrics, customer comparisons, purchasing trends and geographical insights.

## Key Areas of Analysis

- Unique and repeat customer counts.
- Customer retention rate.
- Monthly repeat purchasing trends.
- Revenue by customer.
- Product categories attracting repeat purchases.
- Average time between consecutive purchases.
- Highest-value customers.
- Repeat purchases by city.
- Delivery time comparison by customer type.
- Freight value comparison by customer type.

## Dashboard Preview

![Customer Retention Analysis Dashboard](Images/customer-retention-dashboard.png)

## Key Findings

- **Customer Retention:** Approximately 93,000 unique customers were identified, but only around 3,000 made repeat purchases, resulting in a retention rate of 3%.
- **Purchasing Trends:** February recorded the highest monthly repeat purchase activity, with 348 purchases.
- **Product Categories:** Bed, bath and table led repeat purchases with 509, followed by sports and leisure (359) and health and beauty (291).
- **Customer Location:** São Paulo recorded the highest number of repeat customers (468), followed by Rio de Janeiro (214).
- **Delivery Time:** One-time customers averaged 12.5 delivery days, compared with 12.3 days for repeat customers.
- **Freight Value:** Average freight value was approximately R$20 for one-time customers and R$19 for repeat customers.
- **Purchasing Interval:** Returning customers took an average of 102.11 days between consecutive purchases.
- **Customer Value:** The highest-value customer in the top 10 revenue analysis generated approximately R$14,000 in payment value.

## Business Recommendations

Based on the findings, I recommend that the business:

1. Introduce loyalty programmes and targeted follow-up campaigns to encourage first-time customers to return.
2. Use purchasing patterns to plan customer engagement campaigns during periods of lower repeat purchase activity.
3. Prioritise strong-performing product categories when planning promotions and product recommendations.
4. Explore location-based campaigns to strengthen customer engagement across different cities.
5. Review freight pricing and consider shipping incentives to improve the experience for first-time buyers.
6. Use the average 102-day purchasing interval as a reference for timely customer re-engagement.
7. Introduce personalised offers and loyalty rewards for high-value customers.

## Conclusion

The analysis highlights a significant retention challenge: despite attracting approximately 93,000 unique customers, only around 3% made repeat purchases.

It also reveals differences in purchasing frequency, product category performance, customer value and geographical distribution. These findings provide useful direction for improving customer engagement and developing more targeted retention strategies.

The project gave me practical experience using SQL, Power BI and DAX to prepare data, investigate a business problem and communicate findings through an interactive dashboard.

---

**Project Type:** Data Analytics / Business Intelligence  
**Dataset Period:** 2016–2018  
**Tools:** SQL (SQLite), Power BI and DAX

---

## Author

Olawale Idris  
Data Analyst | Business Intelligence
