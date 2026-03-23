## Architecture Recommendation

For a fast-growing food delivery startup, I would recommend a Data Lakehouse architecture.

The startup collects diverse data types such as GPS logs, customer reviews, payment transactions, and images. A traditional data warehouse is not suitable because it works best with structured data and requires predefined schemas. On the other hand, a data lake can store all types of raw data but lacks strong query performance and governance.

A data lakehouse combines the advantages of both systems. First, it can store structured, semi-structured, and unstructured data in one place, making it ideal for handling logs, text, and images together. Second, it provides better performance for analytics compared to a pure data lake, enabling faster insights for business decisions. Third, it supports data governance and schema enforcement, which ensures data quality and reliability.

Additionally, a lakehouse architecture allows integration with machine learning tools, which is important for recommendation systems, fraud detection, and customer behavior analysis.

Therefore, a data lakehouse is the best choice as it offers flexibility, scalability, and strong analytical capabilities for modern data-driven applications.