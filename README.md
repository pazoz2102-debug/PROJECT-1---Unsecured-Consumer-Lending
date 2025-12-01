# PROJECT 1 — Unsecured Consumer Lending (SQL Database)

## 📌 Overview
This project focuses on building a complete educational SQL Server database for analyzing **unsecured consumer loans**.  
It combines **synthetic micro-data** (applicants, applications, loans, payments) with **real macro-economic indicators** from Israel (interest rates, CPI, credit balances).

The database is designed for training purposes in:
- SQL querying  
- Data modeling  
- Financial analytics  
- Business insights extraction  

---

## 🏦 Database Model
The system includes 11 tables divided into 3 main groups:

### 🧍 Applicants & Core Entities
- **Applicants** – Loan applicant demographic information  
- **RejectionReasons** – Standard decline codes  
- **LoanProducts** – Loan product definitions  
- **Branches** – Bank branch mapping  

### 💳 Operational Lending Tables
- **Applications** – Loan requests, approval/decline logic + constraints  
- **Loans** – Approved loans with rate, term, status  
- **LoanPayments** – Payment history including late/missed behavior  

### 📊 Macro-Economic Data
- **MacroConsumerRatesMonthly** – Monthly avg interest rates  
- **MacroCPI_Monthly** – Consumer Price Index  
- **MacroHouseholdCreditMonthly** – Total unsecured household credit  
