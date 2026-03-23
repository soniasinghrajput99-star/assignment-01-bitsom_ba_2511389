-- Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

-- Products Table
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL
);

-- Sales Representatives Table
CREATE TABLE sales_reps (
    sales_rep_id VARCHAR(10) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100),
    office_address TEXT
);

-- Orders Table
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    sales_rep_id VARCHAR(10),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(10) NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- INSERT DATA

INSERT INTO customers VALUES
('C101','Amit Sharma','amit@gmail.com','Mumbai'),
('C102','Riya Singh','riya@gmail.com','Delhi'),
('C103','John Doe','john@gmail.com','Mumbai'),
('C104','Sara Khan','sara@gmail.com','Pune'),
('C105','Ali Ahmad','ali@gmail.com','Delhi');

INSERT INTO sales_reps VALUES
('R1','Raj Mehta','raj@gmail.com','Mumbai Office'),
('R2','Neha Verma','neha@gmail.com','Delhi Office'),
('R3','Karan Patel','karan@gmail.com','Pune Office'),
('R4','Simran Kaur','simran@gmail.com','Delhi Office'),
('R5','Vikas Gupta','vikas@gmail.com','Mumbai Office');

INSERT INTO products VALUES
('P1','Laptop','Electronics',50000),
('P2','Mouse','Electronics',500),
('P3','Keyboard','Electronics',1500),
('P4','Monitor','Electronics',12000),
('P5','Printer','Electronics',8000);

INSERT INTO orders VALUES
('O1','C101','R1','2024-01-01'),
('O2','C102','R2','2024-01-02'),
('O3','C103','R1','2024-01-03'),
('O4','C104','R3','2024-01-04'),
('O5','C105','R2','2024-01-05');

INSERT INTO order_items VALUES
(1,'O1','P1',1),
(2,'O1','P2',2),
(3,'O2','P3',1),
(4,'O3','P4',1),
(5,'O4','P5',1);