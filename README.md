# 📊 Sales Trend Analysis Using PostgreSQL

## 📌 Task 6: Sales Trend Analysis Using Aggregations

### 🎯 Objective
Analyze monthly revenue and order volume using SQL aggregation functions in PostgreSQL.

---

## 🛠 Tools Used
- PostgreSQL
- pgAdmin

---

## 📂 Dataset Information

**Table Name:** `online_sales`

**Columns Used:**
- transaction_id
- order_date
- product_category
- product_name
- units_sold
- unit_price
- total_revenue
- region
- payment_method

---

## 📈 Analysis Performed

### 1️⃣ Monthly Revenue & Order Volume
- Used `EXTRACT(YEAR FROM order_date)`
- Used `EXTRACT(MONTH FROM order_date)`
- Calculated revenue using `SUM(total_revenue)`
- Calculated order volume using `COUNT(DISTINCT transaction_id)`
- Grouped results using `GROUP BY`
- Sorted results using `ORDER BY`

### 2️⃣ Top 3 Months by Sales
- Sorted revenue in descending order
- Used `LIMIT 3` to get highest performing months

### 3️⃣ Filter by Specific Year
- Used `WHERE EXTRACT(YEAR FROM order_date) = 2024`
- Grouped and sorted monthly results

---

## 🧠 Key SQL Concepts Used

- Aggregate Functions: `SUM()`, `COUNT()`
- `COUNT(DISTINCT)`
- `GROUP BY`
- `ORDER BY`
- `LIMIT`
- `EXTRACT()`
- `WHERE`

---

## 📊 Sample Output Format

| Year | Month | Total Revenue | Order Volume |
|------|-------|--------------|--------------|
| 2024 | 1     | 2899.97     | 2            |
| 2024 | 2     | 859.98      | 2            |

---

## ✅ Outcome

- Learned how to analyze time-based sales trends.
- Understood how to group data by year and month.
- Practiced using aggregate functions in PostgreSQL.
- Extracted meaningful business insights from raw sales data.

---

## 🚀 Conclusion

This task demonstrates how SQL aggregation functions can be used to analyze revenue trends, measure business performance, and identify top-performing months.

---

## Author
**Swati M Patil**
