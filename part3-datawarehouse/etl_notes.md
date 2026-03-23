## ETL Decisions

### Decision 1 — Date Format Standardization
Problem: There is an inconsistent date formats such as '29/08/2023', '12-12-2023', and '2023-02-05' in the dataset.
Resolution: All dates were converted into a uniform 'YYYY-MM-DD' format to ensure consistency and enable accurate time-based analysis.

### Decision 2 — Revenue Calculation
Problem: A revenue column was not included in the dataset.
Resolution: Revenue was calculated using units_sold × unit_price and stored in the fact table.

### Decision 3 — Category Standardization
Problem: Product categories had inconsistent formats like 'electronics' and 'Electronics'.
Resolution: Category values were standardized to a consistent format for accurate reporting.