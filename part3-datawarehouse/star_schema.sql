-- Dimension Table: Date
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    month INT,
    year INT
);

-- Dimension Table: Store
CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    city VARCHAR(50)
);

-- Dimension Table: Product
CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- Fact Table
CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    quantity INT,
    revenue DECIMAL(12,2),

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- Sample Data (minimum 10 rows in fact table)

INSERT INTO dim_date VALUES
(1, '2023-01-15', 1, 2023),
(2, '2023-02-05', 2, 2023),
(3, '2023-08-29', 8, 2023),
(4, '2023-12-12', 12, 2023);

INSERT INTO dim_store VALUES
(1, 'Store A', 'Mumbai'),
(2, 'Store B', 'Delhi');

INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Mobile', 'Electronics'),
(3, 'Shirt', 'Clothing');

INSERT INTO fact_sales VALUES
(1, 1, 1, 1, 10, 500000),
(2, 2, 1, 2, 5, 150000),
(3, 3, 2, 1, 8, 400000),
(4, 4, 2, 2, 6, 180000),
(5, 1, 1, 3, 12, 24000),
(6, 2, 2, 3, 7, 14000),
(7, 3, 1, 2, 9, 270000),
(8, 4, 2, 1, 4, 200000),
(9, 1, 2, 2, 3, 90000),
(10, 2, 1, 1, 2, 100000);