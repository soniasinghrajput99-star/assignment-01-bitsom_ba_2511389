## Anomaly Analysis

### Insert Anomaly
A new product cannot be inserted unless it is associated with an order.

Example:
There is no row where a product exists without an order_id. This means if a new product is introduced but not yet ordered, it cannot be stored.

Columns involved: product_id, product_name, order_id  
Issue: Product data depends on order existenceh limits flexibility in data entry.

---

### Update Anomaly
Customer details are stored in multiple rows.

Example:
Customer with customer_id appears in multiple rows (e.g., rows 2, 5, 8). If the customer_city or customer_email changes, all rows must be updated. Missing even one row will lead to inconsistent data.

Columns involved: customer_id, customer_city, customer_email  
Issue: Repeated data increases the chances of inconsistency.

---

### Delete Anomaly
Deleting a row could lead to loss of important information.

Example:
If a product appears in only one order and that row is deleted, all information about that product is lost.

Columns involved: order_id, product_id  
Issue: Deleting one record removes unrelated data.


## Normalization Justification

Storing all the data in a single table might seem simple at first, but it leads to several problems, as seen in the dataset.

Customer information such as customer_name, customer_city, and customer_email is repeated in multiple rows. For instance, the same customer_id appears again and again, causing unnecessary duplication. If a customer updates their city or email, the change must be made in multiple rows, which increases the risk of errors.

In the same way, product details like product_name, category, and unit_price are also repeated for every order. This not only wastes storage space but also makes updates difficult. For example, if the price of a product changes, it needs to be updated everywhere. Missing even a single row can lead to incorrect data.

Sales representative information, including sales_rep_name and office_address, is also duplicated across records. This further increases redundancy and the possibility of inconsistent data.

Normalization addresses these issues by breaking the data into separate tables such as customers, products, orders, and sales representatives. Each type of data is stored only once, and relationships are maintained using foreign keys.

This approach reduces duplication, ensures consistency, and improves overall data accuracy. Therefore, normalization is not unnecessary complexity, but a fundamental step in designing efficient and reliable database systems.