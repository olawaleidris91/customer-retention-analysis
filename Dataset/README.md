# Dataset Information

## Source

The data used for this project comes from the **Olist Brazilian E-Commerce Public Dataset**, available on Kaggle.

[View and download the dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## About the Dataset

The dataset contains anonymised e-commerce records from Olist, a Brazilian online marketplace. It covers transactions between 2016 and 2018 and provides information about customers, orders, payments, products and deliveries.

## Tables Used

The following tables were used in the analysis:

| Table | Description |
|---|---|
| Customers | Customer details and unique customer identifiers |
| Orders | Order information, status and purchase and delivery dates |
| Payments | Payment methods and payment values |
| Order Items | Products purchased, prices and freight values |
| Products | Product details and category identifiers |
| Product Category Translation | English translations of product categories |

## Data Preparation

The relevant datasets were inspected, cleaned and prepared using SQL in SQLite before being imported into Power BI.

The `customer_unique_id` field was used to identify individual customers across multiple purchases.

**Note:** The original dataset is available through the Kaggle link above. The SQL preparation script used for this project is available in the `SQL` folder.
