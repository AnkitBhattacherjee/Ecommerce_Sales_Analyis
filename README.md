# Sales Analysis using PostgreSQL

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Advanced_Analytics-blue?style=for-the-badge)

## Project Overview

This project simulates real-world e-commerce analytics using a structured Amazon-like transactional dataset containing **20,000+ sales records**. The objective was to analyze customer behavior, product performance, seller efficiency, logistics delays, and revenue trends using advanced **PostgreSQL** queries.

It reflects how SQL is used in production environments to support business decision-making in retail and e-commerce operations.

---

## Key Business Insights

- **Revenue Concentration:** The top 10 products contributed a significant percentage of total platform revenue.
- **Category Profitability:** High-margin categories generated the strongest profit performance.
- **Logistics Delays:** A measurable percentage of orders experienced shipping delays (> 3 days).
- **Customer Retention:** Repeat customers generated a large share of total revenue (strong CLTV impact).
- **Seller Performance:** Certain sellers showed higher cancellation and return ratios.
- **Declining Products:** Year-over-Year analysis identified products with declining revenue performance.

---

## Database Design

The database was designed using a normalized relational schema including:

| Table | Purpose |
| :--- | :--- |
| **Customers** | Customer profiles and account details |
| **Orders** | Order headers, status, and timestamps |
| **Order Items** | Line-item details, quantities, and pricing |
| **Products** | Product catalog and attributes |
| **Categories** | Product category classifications |
| **Sellers** | Vendor and seller information |
| **Payments** | Transaction and payment records |
| **Shipping** | Fulfillment, delivery dates, and delay tracking |
| **Inventory** | Stock levels and product availability |

### Entity-Relationship Diagram (ERD)

An ERD diagram is included in the repository to visualize relationships and foreign key dependencies.

<!-- Replace the path below with your actual ERD image filename -->
![ERD Diagram](ERD.png)

---

## SQL Concepts & Techniques Used

- Complex `JOIN` operations (`INNER`, `LEFT`)
- Common Table Expressions (`CTE`)
- Window Functions (`LAG`, `DENSE_RANK`, `RANK`)
- Aggregations & Conditional Aggregation
- Subqueries
- Date & Time Functions
- Profit Margin Calculation
- Customer Segmentation
- Year-over-Year Revenue Analysis
- Inventory Threshold Detection

---

## Highlighted Analytical Problems Solved

1. **Customer Lifetime Value (CLTV)**  
   Ranked customers based on total lifetime purchase value using window functions.
2. **Monthly Sales Trend Analysis**  
   Used `LAG()` to compare current month revenue with previous month performance.
3. **Shipping Delay Detection**  
   Identified orders shipped more than 3 days after order date to monitor operational inefficiencies.
4. **Profit Margin Ranking**  
   Calculated product-level profit margins using COGS and total sales.
5. **Revenue Contribution by Category**  
   Determined percentage contribution of each product category to total revenue.

---

## Operational Analysis Performed

- High return-rate products identification
- Inactive sellers (no sales in last 6 months)
- Payment success rate breakdown
- Inventory stock alerts (low-stock threshold detection)
- Revenue handled by shipping providers
- Year-over-Year revenue decline comparison

---

## Business Impact Simulation

This project demonstrates how SQL can be used to:

- Monitor revenue performance
- Improve customer retention analysis
- Optimize inventory management
- Detect operational bottlenecks
- Support data-driven decision-making in e-commerce platforms

---

## Tools Used

- PostgreSQL
- SQL
- Relational Database Design
