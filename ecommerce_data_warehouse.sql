CREATE SCHEMA warehouse;
SET search_path TO warehouse;
CREATE TABLE dim_region (
    region_key SERIAL PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL
);
SELECT *
FROM dim_region;
CREATE TABLE dim_customer (
    customer_key SERIAL PRIMARY KEY,
    customer_id VARCHAR(20) UNIQUE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    region_key INT,

    FOREIGN KEY (region_key)
        REFERENCES dim_region(region_key)
);
CREATE TABLE dim_product (
    product_key SERIAL PRIMARY KEY,
    product_id VARCHAR(20) UNIQUE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    subcategory VARCHAR(50),
    brand VARCHAR(50)
);
CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    year INT
);
CREATE TABLE fact_sales (
    sales_key SERIAL PRIMARY KEY,

    order_id VARCHAR(20) NOT NULL,

    date_key INT NOT NULL,
    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    region_key INT NOT NULL,

    quantity INT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount NUMERIC(5,2) DEFAULT 0,

    sales_amount NUMERIC(14,2) NOT NULL,
    cost_amount NUMERIC(14,2) NOT NULL,
    profit_amount NUMERIC(14,2) NOT NULL,

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (region_key)
        REFERENCES dim_region(region_key)
);
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'warehouse'
ORDER BY table_name;
INSERT INTO warehouse.dim_region
(region_name, country)
VALUES
('West', 'India'),
('North', 'India'),
('South', 'India'),
('East', 'India');
SELECT *
FROM warehouse.dim_region
ORDER BY region_key;
INSERT INTO warehouse.dim_customer
(customer_id, customer_name, gender, age, city, region_key)
VALUES
('C001', 'Atharva Patil', 'Male', 24, 'Mumbai', 1),
('C002', 'Rahul Sharma', 'Male', 28, 'Delhi', 2),
('C003', 'Priya Mehta', 'Female', 26, 'Bangalore', 3),
('C004', 'Sneha Joshi', 'Female', 31, 'Pune', 1),
('C005', 'Rohan Kulkarni', 'Male', 29, 'Nagpur', 1),
('C006', 'Neha Shah', 'Female', 27, 'Ahmedabad', 1),
('C007', 'Vikram Singh', 'Male', 35, 'Jaipur', 2),
('C008', 'Anjali Rao', 'Female', 30, 'Chennai', 3),
('C009', 'Karan Desai', 'Male', 25, 'Kolkata', 4),
('C010', 'Pooja Nair', 'Female', 32, 'Kochi', 3),
('C011', 'Arjun Kapoor', 'Male', 27, 'Lucknow', 2),
('C012', 'Meera Iyer', 'Female', 29, 'Hyderabad', 3),
('C013', 'Sahil Gupta', 'Male', 34, 'Surat', 1),
('C014', 'Riya Malhotra', 'Female', 23, 'Delhi', 2),
('C015', 'Nikhil Rao', 'Male', 30, 'Bhubaneswar', 4);
SELECT *
FROM warehouse.dim_customer
ORDER BY customer_key;
INSERT INTO warehouse.dim_product
(product_id, product_name, category, subcategory, brand)
VALUES
('P001', 'Laptop Pro 14', 'Electronics', 'Laptop', 'TechMax'),
('P002', 'Wireless Mouse', 'Electronics', 'Accessories', 'LogiTech'),
('P003', 'Mechanical Keyboard', 'Electronics', 'Accessories', 'KeyPro'),
('P004', 'Smartphone X', 'Electronics', 'Mobile', 'PhoneX'),
('P005', 'Running Shoes', 'Fashion', 'Footwear', 'SportFit'),
('P006', 'Denim Jacket', 'Fashion', 'Clothing', 'UrbanWear'),
('P007', 'Coffee Maker', 'Home', 'Kitchen', 'HomeBrew'),
('P008', 'Office Chair', 'Furniture', 'Office', 'ComfortSeat'),
('P009', 'Backpack', 'Fashion', 'Accessories', 'TravelPro'),
('P010', 'Smart Watch', 'Electronics', 'Wearable', 'TechMax'),
('P011', 'Bluetooth Speaker', 'Electronics', 'Audio', 'SoundMax'),
('P012', 'Air Fryer', 'Home', 'Kitchen', 'HomeBrew'),
('P013', 'Formal Shirt', 'Fashion', 'Clothing', 'UrbanWear'),
('P014', 'Desk Lamp', 'Home', 'Lighting', 'BrightHome'),
('P015', 'Gaming Monitor', 'Electronics', 'Monitor', 'TechMax');
SELECT *
FROM warehouse.dim_product
ORDER BY product_key;
INSERT INTO warehouse.dim_date
(
    date_key,
    full_date,
    day,
    month,
    month_name,
    quarter,
    year
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_key,
    d::DATE AS full_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(MONTH FROM d)::INT AS month,
    TO_CHAR(d, 'Month') AS month_name,
    EXTRACT(QUARTER FROM d)::INT AS quarter,
    EXTRACT(YEAR FROM d)::INT AS year
FROM generate_series(
    '2025-01-01'::DATE,
    '2025-12-31'::DATE,
    INTERVAL '1 day'
) AS d;
SELECT COUNT(*)
FROM warehouse.dim_date;
SELECT *
FROM warehouse.dim_date
ORDER BY full_date
LIMIT 10;
SELECT *
FROM warehouse.dim_date
ORDER BY full_date DESC
LIMIT 10;
SELECT 'dim_region' AS table_name, COUNT(*) AS row_count
FROM warehouse.dim_region

UNION ALL

SELECT 'dim_customer', COUNT(*)
FROM warehouse.dim_customer

UNION ALL

SELECT 'dim_product', COUNT(*)
FROM warehouse.dim_product

UNION ALL

SELECT 'dim_date', COUNT(*)
FROM warehouse.dim_date;
INSERT INTO warehouse.fact_sales
(
    order_id,
    date_key,
    customer_key,
    product_key,
    region_key,
    quantity,
    unit_price,
    discount,
    sales_amount,
    cost_amount,
    profit_amount
)
VALUES
('O001', 20250105, 1, 1, 1, 1, 75000, 0.05, 71250, 60000, 11250),
('O002', 20250112, 2, 2, 2, 2, 1500, 0.10, 2700, 1800, 900),
('O003', 20250120, 3, 4, 3, 1, 45000, 0.05, 42750, 35000, 7750),
('O004', 20250203, 4, 5, 1, 2, 3000, 0.10, 5400, 3500, 1900),
('O005', 20250215, 5, 8, 1, 1, 12000, 0.05, 11400, 8500, 2900),
('O006', 20250227, 6, 10, 1, 1, 18000, 0.10, 16200, 12000, 4200),
('O007', 20250308, 7, 3, 2, 2, 3500, 0.05, 6650, 4800, 1850),
('O008', 20250319, 8, 7, 3, 1, 6000, 0.10, 5400, 4000, 1400),
('O009', 20250329, 9, 6, 4, 2, 2500, 0.05, 4750, 3000, 1750),
('O010', 20250405, 10, 9, 3, 1, 3000, 0.10, 2700, 1900, 800),
('O011', 20250417, 11, 11, 2, 1, 5500, 0.05, 5225, 3900, 1325),
('O012', 20250428, 12, 12, 3, 1, 8000, 0.10, 7200, 5600, 1600),
('O013', 20250506, 13, 15, 1, 1, 28000, 0.05, 26600, 22000, 4600),
('O014', 20250518, 14, 13, 2, 2, 2200, 0.10, 3960, 2800, 1160),
('O015', 20250530, 15, 14, 4, 3, 1800, 0.05, 5130, 3300, 1830),
('O016', 20250604, 1, 4, 1, 1, 45000, 0.10, 40500, 35000, 5500),
('O017', 20250616, 2, 1, 2, 1, 75000, 0.05, 71250, 60000, 11250),
('O018', 20250625, 3, 10, 3, 2, 18000, 0.05, 34200, 24000, 10200),
('O019', 20250703, 4, 8, 1, 1, 12000, 0.10, 10800, 8500, 2300),
('O020', 20250714, 5, 5, 1, 3, 3000, 0.05, 8550, 5250, 3300),
('O021', 20250726, 6, 2, 1, 3, 1500, 0.10, 4050, 2700, 1350),
('O022', 20250802, 7, 7, 2, 2, 6000, 0.05, 11400, 8000, 3400),
('O023', 20250813, 8, 3, 3, 1, 3500, 0.10, 3150, 2400, 750),
('O024', 20250825, 9, 1, 4, 1, 75000, 0.05, 71250, 60000, 11250),
('O025', 20250905, 10, 6, 3, 2, 2500, 0.10, 4500, 3000, 1500),
('O026', 20250917, 11, 8, 2, 1, 12000, 0.05, 11400, 8500, 2900),
('O027', 20250929, 12, 10, 3, 1, 18000, 0.10, 16200, 12000, 4200),
('O028', 20251007, 13, 15, 1, 2, 28000, 0.05, 53200, 44000, 9200),
('O029', 20251019, 14, 9, 2, 2, 3000, 0.10, 5400, 3800, 1600),
('O030', 20251031, 15, 13, 4, 2, 2200, 0.05, 4180, 2800, 1380),
('O031', 20251106, 1, 11, 1, 2, 5500, 0.10, 9900, 7800, 2100),
('O032', 20251118, 2, 12, 2, 1, 8000, 0.05, 7600, 5600, 2000),
('O033', 20251127, 3, 4, 3, 2, 45000, 0.10, 81000, 70000, 11000),
('O034', 20251204, 4, 14, 1, 3, 1800, 0.05, 5130, 3300, 1830),
('O035', 20251212, 5, 5, 1, 2, 3000, 0.10, 5400, 3500, 1900),
('O036', 20251220, 6, 1, 1, 1, 75000, 0.05, 71250, 60000, 11250),
('O037', 20251223, 7, 10, 2, 2, 18000, 0.10, 32400, 24000, 8400),
('O038', 20251227, 8, 7, 3, 2, 6000, 0.05, 11400, 8000, 3400),
('O039', 20251229, 9, 6, 4, 1, 2500, 0.10, 2250, 1500, 750),
('O040', 20251230, 10, 15, 3, 1, 28000, 0.05, 26600, 22000, 4600);
SELECT COUNT(*) AS total_transactions
FROM warehouse.fact_sales;

SELECT *
FROM warehouse.fact_sales
ORDER BY sales_key
LIMIT 10;

SELECT COUNT(*) AS invalid_customer_keys
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key
WHERE c.customer_key IS NULL;

SELECT COUNT(*) AS invalid_product_keys
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
WHERE p.product_key IS NULL;

SELECT COUNT(*) AS invalid_date_keys
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;

SELECT COUNT(*) AS invalid_region_keys
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_region r
    ON f.region_key = r.region_key
WHERE r.region_key IS NULL;

SELECT
    sales_key,
    sales_amount,
    cost_amount,
    profit_amount,
    sales_amount - cost_amount AS calculated_profit
FROM warehouse.fact_sales
WHERE profit_amount <> sales_amount - cost_amount;

SELECT *
FROM warehouse.fact_sales
WHERE quantity <= 0;

SELECT *
FROM warehouse.fact_sales
WHERE sales_amount < 0;

SELECT *
FROM warehouse.fact_sales
WHERE cost_amount < 0;

SELECT *
FROM warehouse.fact_sales
WHERE discount < 0
   OR discount > 1;

SELECT *
FROM warehouse.fact_sales;

SELECT
    SUM(sales_amount) AS total_revenue
FROM warehouse.fact_sales;

SELECT
    SUM(cost_amount) AS total_cost
FROM warehouse.fact_sales; 

SELECT
    SUM(profit_amount) AS total_profit
FROM warehouse.fact_sales;

SELECT
    SUM(quantity) AS total_quantity_sold
FROM warehouse.fact_sales;

SELECT
    COUNT(*) AS total_transactions
FROM warehouse.fact_sales;

SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    SUM(sales_amount) AS total_revenue,
    SUM(cost_amount) AS total_cost,
    SUM(profit_amount) AS total_profit,
    AVG(sales_amount) AS average_transaction_value
FROM warehouse.fact_sales;

SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC;

SELECT
    p.category,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;

SELECT
    p.category,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.cost_amount) AS total_cost,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;

SELECT
    p.category,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit,
    ROUND(
        SUM(f.profit_amount) /
        NULLIF(SUM(f.sales_amount), 0) * 100,
        2
    ) AS profit_margin_percent
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY profit_margin_percent DESC;

SELECT
    r.region_name,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f
JOIN warehouse.dim_region r
    ON f.region_key = r.region_key
GROUP BY r.region_name
ORDER BY total_revenue DESC;

SELECT
    c.customer_name,
    c.city,
    r.region_name,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f

JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key

JOIN warehouse.dim_region r
    ON f.region_key = r.region_key

GROUP BY
    c.customer_name,
    c.city,
    r.region_name

ORDER BY total_revenue DESC;

SELECT
    c.customer_name,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f
JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
HAVING SUM(f.sales_amount) > 50000
ORDER BY total_revenue DESC;

SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue,

    CASE
        WHEN SUM(f.sales_amount) >= 50000
            THEN 'High Revenue'

        WHEN SUM(f.sales_amount) >= 20000
            THEN 'Medium Revenue'

        ELSE 'Low Revenue'
    END AS revenue_category

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY p.product_name

ORDER BY total_revenue DESC;

SELECT
    d.year,
    d.month,
    d.month_name,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f

JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

GROUP BY
    d.year,
    d.month,
    d.month_name

ORDER BY
    d.year,
    d.month;

SELECT
    d.year,
    d.quarter,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f

JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

GROUP BY
    d.year,
    d.quarter

ORDER BY
    d.year,
    d.quarter;	

SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 5;	

SELECT
    c.customer_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f
JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT
    ROUND(
        SUM(sales_amount) /
        NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM warehouse.fact_sales;

SELECT
    p.category,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
HAVING SUM(f.sales_amount) > 50000
ORDER BY total_revenue DESC;

WITH customer_sales AS
(
    SELECT
        customer_key,
        SUM(sales_amount) AS total_revenue
    FROM warehouse.fact_sales
    GROUP BY customer_key
)

SELECT
    c.customer_name,
    cs.total_revenue
FROM customer_sales cs
JOIN warehouse.dim_customer c
    ON cs.customer_key = c.customer_key
WHERE cs.total_revenue > 50000
ORDER BY cs.total_revenue DESC;

WITH product_performance AS
(
    SELECT
        product_key,
        SUM(sales_amount) AS total_revenue,
        SUM(profit_amount) AS total_profit
    FROM warehouse.fact_sales
    GROUP BY product_key
)

SELECT
    p.product_name,
    pp.total_revenue,
    pp.total_profit,
    ROUND(
        pp.total_profit /
        NULLIF(pp.total_revenue, 0) * 100,
        2
    ) AS profit_margin
FROM product_performance pp
JOIN warehouse.dim_product p
    ON pp.product_key = p.product_key
ORDER BY pp.total_revenue DESC;

WITH category_sales AS
(
    SELECT
        p.category,
        SUM(f.sales_amount) AS total_revenue
    FROM warehouse.fact_sales f
    JOIN warehouse.dim_product p
        ON f.product_key = p.product_key
    GROUP BY p.category
),

average_sales AS
(
    SELECT
        AVG(total_revenue) AS avg_category_revenue
    FROM category_sales
)

SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key
GROUP BY p.product_name
HAVING SUM(f.sales_amount) >
(
    SELECT AVG(product_revenue)
    FROM
    (
        SELECT
            product_key,
            SUM(sales_amount) AS product_revenue
        FROM warehouse.fact_sales
        GROUP BY product_key
    ) AS product_sales
)
ORDER BY total_revenue DESC;

SELECT
    p.product_name,
    p.category,
    SUM(f.sales_amount) AS total_revenue,

    RANK() OVER (
        ORDER BY SUM(f.sales_amount) DESC
    ) AS revenue_rank

FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_name,
    p.category

ORDER BY revenue_rank;

SELECT
    p.product_name,
    p.category,
    SUM(f.sales_amount) AS total_revenue,

    RANK() OVER (
        PARTITION BY p.category
        ORDER BY SUM(f.sales_amount) DESC
    ) AS category_rank

FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_name,
    p.category

ORDER BY
    p.category,
    category_rank;

SELECT
    p.product_name,
    p.category,
    SUM(f.sales_amount) AS total_revenue,

    ROW_NUMBER() OVER (
        ORDER BY SUM(f.sales_amount) DESC
    ) AS row_num

FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_name,
    p.category

ORDER BY row_num;	

SELECT
    d.full_date,
    f.sales_amount,

    SUM(f.sales_amount) OVER (
        ORDER BY d.full_date
    ) AS running_revenue

FROM warehouse.fact_sales f
JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

ORDER BY d.full_date;

WITH monthly_sales AS
(
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.sales_amount) AS total_revenue
    FROM warehouse.fact_sales f
    JOIN warehouse.dim_date d
        ON f.date_key = d.date_key
    GROUP BY
        d.year,
        d.month,
        d.month_name
)

SELECT
    year,
    month,
    month_name,
    total_revenue,

    LAG(total_revenue) OVER (
        ORDER BY year, month
    ) AS previous_month_revenue

FROM monthly_sales

ORDER BY year, month;

WITH monthly_sales AS
(
    SELECT
        d.year,
        d.month,
        d.month_name,
        SUM(f.sales_amount) AS total_revenue
    FROM warehouse.fact_sales f
    JOIN warehouse.dim_date d
        ON f.date_key = d.date_key
    GROUP BY
        d.year,
        d.month,
        d.month_name
)

SELECT
    year,
    month,
    month_name,
    total_revenue,

    LAG(total_revenue) OVER (
        ORDER BY year, month
    ) AS previous_month_revenue,

    total_revenue -
    LAG(total_revenue) OVER (
        ORDER BY year, month
    ) AS revenue_change

FROM monthly_sales

ORDER BY year, month;

WITH product_sales AS
(
    SELECT
        p.product_name,
        p.category,
        SUM(f.sales_amount) AS total_revenue
    FROM warehouse.fact_sales f
    JOIN warehouse.dim_product p
        ON f.product_key = p.product_key
    GROUP BY
        p.product_name,
        p.category
),

ranked_products AS
(
    SELECT
        product_name,
        category,
        total_revenue,

        RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS category_rank

    FROM product_sales
)

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit,

    RANK() OVER (
        ORDER BY SUM(f.sales_amount) DESC
    ) AS customer_rank

FROM warehouse.fact_sales f

JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY customer_rank;

WITH customer_region_sales AS
(
    SELECT
        r.region_name,
        c.customer_id,
        c.customer_name,
        SUM(f.sales_amount) AS total_revenue

    FROM warehouse.fact_sales f

    JOIN warehouse.dim_customer c
        ON f.customer_key = c.customer_key

    JOIN warehouse.dim_region r
        ON f.region_key = r.region_key

    GROUP BY
        r.region_name,
        c.customer_id,
        c.customer_name
),

ranked_customers AS
(
    SELECT
        region_name,
        customer_id,
        customer_name,
        total_revenue,

        RANK() OVER (
            PARTITION BY region_name
            ORDER BY total_revenue DESC
        ) AS regional_rank

    FROM customer_region_sales
)

SELECT
    region_name,
    customer_id,
    customer_name,
    total_revenue
FROM ranked_customers
WHERE regional_rank = 1
ORDER BY total_revenue DESC;

WITH customer_region_sales AS
(
    SELECT
        r.region_name,
        c.customer_id,
        c.customer_name,
        SUM(f.sales_amount) AS total_revenue

    FROM warehouse.fact_sales f

    JOIN warehouse.dim_customer c
        ON f.customer_key = c.customer_key

    JOIN warehouse.dim_region r
        ON f.region_key = r.region_key

    GROUP BY
        r.region_name,
        c.customer_id,
        c.customer_name
),

ranked_customers AS
(
    SELECT
        region_name,
        customer_id,
        customer_name,
        total_revenue,

        RANK() OVER (
            PARTITION BY region_name
            ORDER BY total_revenue DESC
        ) AS regional_rank

    FROM customer_region_sales
)

SELECT
    region_name,
    customer_id,
    customer_name,
    total_revenue
FROM ranked_customers
WHERE regional_rank = 1
ORDER BY total_revenue DESC;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.cost_amount) AS total_cost,
    SUM(f.profit_amount) AS total_profit,

    ROUND(
        SUM(f.profit_amount)
        / NULLIF(SUM(f.sales_amount), 0) * 100,
        2
    ) AS profit_margin_percent

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_profit DESC;

SELECT
    p.product_name,
    p.category,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit,

    ROUND(
        SUM(f.profit_amount)
        / NULLIF(SUM(f.sales_amount), 0) * 100,
        2
    ) AS profit_margin_percent

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_name,
    p.category

HAVING
    SUM(f.sales_amount) > 20000
    AND
    SUM(f.profit_amount)
    / NULLIF(SUM(f.sales_amount), 0) < 0.20

ORDER BY total_revenue DESC;

WITH category_sales AS
(
    SELECT
        p.category,
        SUM(f.sales_amount) AS category_revenue
    FROM warehouse.fact_sales f

    JOIN warehouse.dim_product p
        ON f.product_key = p.product_key

    GROUP BY p.category
)

SELECT
    category,
    category_revenue,

    ROUND(
        category_revenue
        / NULLIF(SUM(category_revenue) OVER (), 0)
        * 100,
        2
    ) AS revenue_contribution_percent

FROM category_sales

ORDER BY category_revenue DESC;

SELECT
    p.product_name,
    p.category,
    SUM(f.quantity) AS total_units_sold,
    COUNT(DISTINCT f.order_id) AS total_orders

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY
    p.product_name,
    p.category

ORDER BY total_units_sold DESC;

SELECT
    p.product_name,
    SUM(f.quantity) AS total_units_sold,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY p.product_name

ORDER BY total_units_sold DESC;

SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.quantity) AS total_units_sold,

    ROUND(
        SUM(f.sales_amount)
        / NULLIF(SUM(f.quantity), 0),
        2
    ) AS average_selling_price

FROM warehouse.fact_sales f

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

GROUP BY p.product_name

ORDER BY average_selling_price DESC;

SELECT
    f.discount,
    COUNT(*) AS total_transactions,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit,
    ROUND(AVG(f.profit_amount), 2) AS average_profit

FROM warehouse.fact_sales f

GROUP BY f.discount

ORDER BY f.discount;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.sales_amount) AS total_revenue

FROM warehouse.fact_sales f

JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key

GROUP BY
    c.customer_id,
    c.customer_name

HAVING COUNT(DISTINCT f.order_id) > 1

ORDER BY total_orders DESC;

SELECT
    d.year,
    d.quarter,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit,

    ROUND(
        SUM(f.profit_amount)
        / NULLIF(SUM(f.sales_amount), 0) * 100,
        2
    ) AS profit_margin_percent

FROM warehouse.fact_sales f

JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

GROUP BY
    d.year,
    d.quarter

ORDER BY
    d.year,
    d.quarter;

SELECT
    d.month,
    d.month_name,
    SUM(f.sales_amount) AS total_revenue,
    SUM(f.profit_amount) AS total_profit

FROM warehouse.fact_sales f

JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

GROUP BY
    d.month,
    d.month_name

ORDER BY total_revenue DESC
LIMIT 1;

SELECT
    COUNT(*) AS total_rows,
    COUNT(order_id) AS order_id_present,
    COUNT(date_key) AS date_key_present,
    COUNT(customer_key) AS customer_key_present,
    COUNT(product_key) AS product_key_present,
    COUNT(region_key) AS region_key_present,
    COUNT(quantity) AS quantity_present,
    COUNT(sales_amount) AS sales_present,
    COUNT(cost_amount) AS cost_present,
    COUNT(profit_amount) AS profit_present
FROM warehouse.fact_sales;

SELECT
    order_id,
    COUNT(*) AS occurrence_count
FROM warehouse.fact_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    customer_id,
    COUNT(*) AS occurrence_count
FROM warehouse.dim_customer
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    product_id,
    COUNT(*) AS occurrence_count
FROM warehouse.dim_product
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_fact_rows,

    COUNT(c.customer_key) AS valid_customers,
    COUNT(p.product_key) AS valid_products,
    COUNT(d.date_key) AS valid_dates,
    COUNT(r.region_key) AS valid_regions

FROM warehouse.fact_sales f

LEFT JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key

LEFT JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

LEFT JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

LEFT JOIN warehouse.dim_region r
    ON f.region_key = r.region_key;

SELECT
    COUNT(*) AS incorrect_profit_records
FROM warehouse.fact_sales
WHERE profit_amount <> sales_amount - cost_amount;	

SELECT
    sales_key,
    quantity,
    unit_price,
    discount,
    sales_amount,
    ROUND(
        quantity * unit_price * (1 - discount),
        2
    ) AS calculated_sales
FROM warehouse.fact_sales
WHERE sales_amount <>
      ROUND(
          quantity * unit_price * (1 - discount),
          2
      );

SELECT
    'Fact Sales' AS table_name,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_ids,
    COUNT(*) FILTER (WHERE sales_amount IS NULL) AS null_sales,
    COUNT(*) FILTER (WHERE quantity <= 0) AS invalid_quantity,
    COUNT(*) FILTER (WHERE sales_amount < 0) AS negative_sales,
    COUNT(*) FILTER (WHERE profit_amount < 0) AS negative_profit
FROM warehouse.fact_sales;	

CREATE OR REPLACE VIEW warehouse.vw_sales_analysis AS
SELECT
    f.sales_key,
    f.order_id,

    d.full_date,
    d.month,
    d.month_name,
    d.quarter,
    d.year,

    c.customer_id,
    c.customer_name,
    c.city,

    p.product_id,
    p.product_name,
    p.category,
    p.subcategory,
    p.brand,

    r.region_name,
    r.country,

    f.quantity,
    f.unit_price,
    f.discount,
    f.sales_amount,
    f.cost_amount,
    f.profit_amount

FROM warehouse.fact_sales f

JOIN warehouse.dim_date d
    ON f.date_key = d.date_key

JOIN warehouse.dim_customer c
    ON f.customer_key = c.customer_key

JOIN warehouse.dim_product p
    ON f.product_key = p.product_key

JOIN warehouse.dim_region r
    ON f.region_key = r.region_key;

SELECT *
FROM warehouse.vw_sales_analysis
LIMIT 10;

SELECT
    category,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit
FROM warehouse.vw_sales_analysis
GROUP BY category
ORDER BY revenue DESC;

CREATE INDEX idx_fact_sales_date
ON warehouse.fact_sales(date_key);

CREATE INDEX idx_fact_sales_customer
ON warehouse.fact_sales(customer_key);

CREATE INDEX idx_fact_sales_product
ON warehouse.fact_sales(product_key);

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'warehouse'
ORDER BY tablename, indexname;

EXPLAIN ANALYZE
SELECT
    *
FROM warehouse.fact_sales
WHERE date_key = 20250604;

SELECT
    category,
    SUM(sales_amount) AS total_revenue,
    SUM(profit_amount) AS total_profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS profit_margin
FROM warehouse.vw_sales_analysis
GROUP BY category
ORDER BY total_revenue DESC;

SELECT
    region_name,
    SUM(sales_amount) AS total_revenue,
    SUM(profit_amount) AS total_profit
FROM warehouse.vw_sales_analysis
GROUP BY region_name
ORDER BY total_revenue DESC;

SELECT
    product_name,
    category,
    SUM(sales_amount) AS total_revenue,
    SUM(profit_amount) AS total_profit
FROM warehouse.vw_sales_analysis
GROUP BY
    product_name,
    category
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(sales_amount) AS total_revenue,
    SUM(cost_amount) AS total_cost,
    SUM(profit_amount) AS total_profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS overall_profit_margin
FROM warehouse.vw_sales_analysis;

SELECT
    category,
    SUM(quantity) AS units_sold,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS profit_margin
FROM warehouse.vw_sales_analysis
GROUP BY category
ORDER BY revenue DESC;

SELECT
    region_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS profit_margin
FROM warehouse.vw_sales_analysis
GROUP BY region_name
ORDER BY revenue DESC;

SELECT
    product_name,
    category,
    SUM(quantity) AS units_sold,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit
FROM warehouse.vw_sales_analysis
GROUP BY
    product_name,
    category
ORDER BY revenue DESC
LIMIT 10;

SELECT
    customer_name,
    city,
    region_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit
FROM warehouse.vw_sales_analysis
GROUP BY
    customer_name,
    city,
    region_name
ORDER BY revenue DESC
LIMIT 10;

SELECT
    year,
    month,
    month_name,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit
FROM warehouse.vw_sales_analysis
GROUP BY
    year,
    month,
    month_name
ORDER BY
    year,
    month;

SELECT
    product_name,
    category,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS profit_margin
FROM warehouse.vw_sales_analysis
GROUP BY
    product_name,
    category
ORDER BY profit DESC
LIMIT 1;	

SELECT
    product_name,
    category,
    SUM(sales_amount) AS revenue,
    SUM(profit_amount) AS profit,
    ROUND(
        SUM(profit_amount)
        / NULLIF(SUM(sales_amount), 0) * 100,
        2
    ) AS profit_margin
FROM warehouse.vw_sales_analysis
GROUP BY
    product_name,
    category
HAVING SUM(sales_amount) > 0
ORDER BY profit_margin DESC
LIMIT 1;

SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE order_id IS NULL
    ) AS null_orders,

    COUNT(*) FILTER (
        WHERE customer_key IS NULL
    ) AS null_customers,

    COUNT(*) FILTER (
        WHERE product_key IS NULL
    ) AS null_products,

    COUNT(*) FILTER (
        WHERE sales_amount IS NULL
    ) AS null_sales,

    COUNT(*) FILTER (
        WHERE quantity <= 0
    ) AS invalid_quantity,

    COUNT(*) FILTER (
        WHERE sales_amount < 0
    ) AS negative_sales,

    COUNT(*) FILTER (
        WHERE profit_amount <> sales_amount - cost_amount
    ) AS incorrect_profit
FROM warehouse.fact_sales;
