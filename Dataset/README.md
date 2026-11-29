# Dataset

This folder contains the CSV files used for the Customer Retention Analysis project.

The data is based on the [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), covering orders made between 2016 and 2018.

## Using the Data

The CSV files can be imported into SQLite using DB Browser for SQLite or another SQLite-compatible tool.

To recreate the database:

1. Create a new SQLite database.
2. Import each CSV file as a separate table.
3. Keep the original filenames and use the corresponding table names.
4. Check that the column names match those referenced in the SQL script.
5. Open the SQL script in the `SQL` folder and run the queries.

## Note

Some files contain cleaned or prepared versions of the original Olist tables. These were used to make the analysis easier and more consistent.

The original dataset is available through the Kaggle link above.
