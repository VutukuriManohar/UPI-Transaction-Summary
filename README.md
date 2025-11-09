# UPI Transactions Analysis & Power BI Dashboard

This project showcases a complete end-to-end data analytics workflow using a sample UPI transactions dataset. The goal is to explore transactional patterns, customer behavior, banking flow, merchant interactions, and generate meaningful insights visualized through an interactive Power BI dashboard.

---

## 📂 Project Structure

UPI-Transactions-Analysis/
│
├── data/
│ ├── upi_transactions.csv # Dataset used for analysis
│
├── notebooks/
│ ├── data_exploration.ipynb # Pandas, numpy, SQL queries, EDA
│
├── sql/
│ ├── create_table.sql
│ ├── insert_data.sql
│ ├── analysis_queries.sql # SQL questions and solutions
│
├── dashboard/
│ ├── powerbi_dashboard.pbix
│ ├── dashboard_preview.png # Screenshot of the dashboard
│
└── README.md

yaml
Copy code

---

## 📊 Dataset Description

The dataset contains UPI transaction details such as:

| Column Name      | Description                                   |
| ---------------- | --------------------------------------------- |
| TransactionID    | Unique identifier for each transaction        |
| TransactionDate  | Transaction date                              |
| TransactionTime  | Transaction time                              |
| Amount           | Transaction amount                            |
| BankNameSent     | Bank sending the payment                      |
| BankNameReceived | Bank receiving the payment                    |
| RemainingBalance | Balance after the transaction                 |
| City             | Customer city                                 |
| Gender           | Customer gender                               |
| TransactionType  | Payment or Transfer                           |
| Status           | Success or Failed                             |
| DeviceType       | Mobile, Laptop, Tablet                        |
| PaymentMethod    | UPI ID / QR Code / Phone Number               |
| MerchantName     | Merchant involved (Amazon, Zomato, etc.)      |
| Purpose          | Reason for transaction (Food, Shopping, etc.) |
| CustomerAge      | Age of customer                               |
| PaymentMode      | Instant / Scheduled                           |
| Currency         | Currency of transaction                       |

---

## 🚀 Highlights of the Project

### ✅ 1. Data Cleaning & Preprocessing

- Fixed invalid timestamps
- Formatted dates
- Standardized categorical columns
- Encoded special characters in passwords for DB connections

---

### ✅ 2. SQL Analysis

Included **25+ SQL questions** covering:

- Aggregations
- Grouping and filtering
- Sorting & LIMIT
- Subqueries
- HAVING clause
- Date & time functions
- Merchant analysis
- Payment method distribution
- Success vs failed transactions

---

### ✅ 3. Power BI Dashboard

The interactive dashboard contains:

- KPIs: Total Amount, Total Transactions, Success Rate
- Transaction trend over time
- City-wise transaction insights
- Merchant performance breakdown
- Payment method comparison
- Device type usage patterns
- Failure analysis visual
- Drill-through transaction details

---

## 🔧 Tech Stack Used

- **Python 3**
- **Pandas / NumPy**
- **SQLAlchemy**
- **MySQL**
- **Power BI**
- **VS Code**
- **Git & GitHub**

---

## 🧪 Sample SQL Queries

```sql
-- Total successful transactions
SELECT COUNT(*)
FROM upitransactions
WHERE Status = 'Success';

-- Total amount grouped by Merchant
SELECT MerchantName, SUM(Amount)
FROM upitransactions
GROUP BY MerchantName
ORDER BY SUM(Amount) DESC;
📈 Dashboard Preview

🧰 How to Run the Project
1️⃣ Clone this repository
bash
Copy code
git clone https://github.com/yourusername/UPI-Transactions-Analysis.git
cd UPI-Transactions-Analysis
2️⃣ Install required Python packages
bash
Copy code
pip install -r requirements.txt
3️⃣ Import dataset into MySQL
Run:

sql
Copy code
source sql/create_table.sql;
source sql/insert_data.sql;
4️⃣ Open Power BI dashboard
text
Copy code
dashboard/powerbi_dashboard.pbix
```
