# SQL & Data Warehouse Analysis Project

A PostgreSQL-based SQL data warehouse project designed to analyze sales, customer, product, regional, and profitability data using a basic star-schema approach.
## Project Overview

This project demonstrates the design and analysis of a relational data warehouse using PostgreSQL and SQL.

The project uses a basic star-schema structure consisting of a central fact table and multiple dimension tables. SQL queries were developed to validate the data and generate business insights related to revenue, profit, customers, products, categories, regions, and sales trends.

The project also demonstrates advanced SQL techniques including joins, aggregate functions, GROUP BY, HAVING, CASE expressions, subqueries, Common Table Expressions (CTEs), window functions, ranking, running totals, and LAG().
## Objectives

- Design a basic relational data warehouse using a star-schema approach.
- Create fact and dimension tables with appropriate relationships.
- Apply primary keys and foreign keys.
- Load and validate transactional data.
- Perform data quality and consistency checks.
- Analyze sales, revenue, cost, and profitability.
- Identify top-performing products and customers.
- Analyze regional and category-level performance.
- Analyze monthly and quarterly sales trends.
- Use advanced SQL techniques for business analysis.
- Create reusable analytical views.
- Apply indexing and basic query-performance analysis.
## Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin
- Relational Database
- Data Warehouse / Star Schema
## Data Warehouse Schema

The project follows a basic star-schema design.

### Fact Table

**fact_sales**

Contains transactional sales information such as:

- Order ID
- Date Key
- Customer Key
- Product Key
- Region Key
- Quantity
- Unit Price
- Discount
- Sales Amount
- Cost Amount
- Profit Amount

### Dimension Tables

**dim_customer**
- Customer information
- Customer name
- City
- Customer ID

**dim_product**
- Product information
- Product name
- Category
- Subcategory
- Brand

**dim_date**
- Date information
- Date
- Month
- Month Name
- Quarter
- Year

**dim_region**
- Geographic information
- Region
- Country
## SQL Techniques Used

### SQL Fundamentals
- SELECT
- WHERE
- ORDER BY
- LIMIT
- DISTINCT

### Aggregations
- COUNT()
- SUM()
- AVG()
- GROUP BY
- HAVING

### Joins
- INNER JOIN
- LEFT JOIN
- Multi-table joins

### Advanced SQL
- CASE expressions
- Subqueries
- Common Table Expressions (CTEs)
- RANK()
- ROW_NUMBER()
- LAG()
- PARTITION BY
- Window functions
- Running totals

### Database Concepts
- Primary keys
- Foreign keys
- Relationships
- Normalization
- Star schema
- Views
- Indexes
- EXPLAIN ANALYZE
## Data Quality & Validation

Data quality checks were performed to verify the accuracy and consistency of the warehouse.

Validation included:

- NULL value checks
- Duplicate record checks
- Primary key validation
- Foreign key / referential integrity checks
- Invalid quantity checks
- Negative sales checks
- Profit calculation validation
- Sales calculation validation
- Consistency checks across fact and dimension tables

### Validation Result

All 40 fact records passed the final validation checks with:

- 0 NULL orders
- 0 NULL customers
- 0 NULL products
- 0 NULL sales values
- 0 invalid quantities
- 0 negative sales records
- 0 incorrect profit calculations
## Business Analysis

The SQL analysis covered:

- Overall revenue and profit performance
- Revenue and profit by product category
- Regional sales performance
- Product-level revenue and profitability
- Customer revenue and order analysis
- Top-performing products
- Top customers
- Monthly revenue trends
- Quarterly performance
- Profit margin analysis
- Revenue contribution by category
- Repeat customer analysis
- Discount analysis
- Running revenue
- Month-over-month revenue comparison
## Key Business Insights

- The business generated ₹820,275 in total revenue from 40 orders.
- Total profit was ₹162,525 with an overall profit margin of 19.81%.
- Electronics generated the highest revenue at ₹686,325.
- Electronics accounted for approximately 83.7% of total revenue.
- Fashion achieved the highest category-level profit margin at 34.06%.
- The West region generated the highest revenue at ₹339,630.
- North achieved the highest regional profit margin at 22.02%.
- Laptop Pro 14 was the highest-revenue product with ₹285,000 in revenue.
- Running Shoes achieved the highest product-level profit margin at 36.69%.
- December generated the highest monthly revenue at ₹154,430.
- December also generated the highest monthly profit at ₹32,130.
- Priya Mehta was the highest-revenue customer with ₹157,950.
## Project Structure

```text
SQL-Data-Warehouse-Analysis/
│
├── ecommerce_project.sql
├── README.md
└── screenshots/

---

# STEP 12 — Add How to Run

```markdown
## How to Run the Project

1. Install PostgreSQL and pgAdmin.
2. Create a PostgreSQL database.
3. Open the Query Tool in pgAdmin.
4. Open `ecommerce_project.sql`.
5. Execute the SQL script sequentially.
6. Verify that the schema, tables, data, views, and indexes are created successfully.
7. Run the analytical queries to reproduce the business analysis results.
## Conclusion

This project demonstrates the use of PostgreSQL and SQL to build and analyze a basic data warehouse.

The project combines database design, data validation, analytical SQL, data warehousing concepts, and business analysis to transform transactional sales data into meaningful business insights.

It demonstrates practical SQL skills relevant to entry-level SQL and Data Analyst roles.
## Project Screenshots

### 1. Data Warehouse Schema

![Data Warehouse Schema](screenshots/01_database_schema.png)

### 2. Category Analysis

![Category Analysis](screenshots/02_category_analysis.png)

### 3. Business KPIs

![Business KPIs](screenshots/03_business_kpis.png)

### 4. Data Validation

![Data Validation](screenshots/04_data_validation.png)
