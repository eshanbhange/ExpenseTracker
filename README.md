# ExpenseTracker Pro

A modern desktop Expense Tracking application built using **PySide6**, **Qt/QML**, and **SQLite**. The application provides a professional dark-themed interface for tracking daily expenses, managing budgets, analyzing spending habits, and exporting financial data.

---

# Features

## Expense Management

* Add new expenses
* Edit existing expenses
* Delete expenses
* Real-time data updates
* Persistent SQLite storage

## Smart Expense Tracking

* Search expenses instantly
* Category-based filtering
* Sort by:

  * Newest First
  * Oldest First
  * Highest Amount
  * Lowest Amount

## Analytics Dashboard

* Total Spending
* Total Transactions
* Top Spending Category
* Average Expense
* Category-wise Spending Distribution

## Budget Management

* Set Monthly Budget
* Edit Budget Anytime
* Budget Progress Tracking
* Budget Warning Alerts
* Budget Exceeded Notifications

## Export Functionality

* Export all expenses to CSV
* One-click report generation

## User Experience

* Modern Dark Theme
* Responsive Desktop Layout
* Animated UI Components
* Real-Time Dashboard Updates
* Professional Card-Based Interface
* Category Icons & Color Coding

---

# Tech Stack

## Frontend

* Qt Quick (QML)
* Qt Quick Controls 2
* JavaScript (inside QML)

## Backend

* Python 3
* PySide6

## Database

* SQLite3

---

# Categories Supported

* Food
* Travel
* Shopping
* Bills
* Entertainment
* Other

---

# Project Structure

```text
ExpenseTracker/
│
├── main.py
├── expenses.db
├── expenses_export.csv
├── requirements.txt
├── README.md
│
├── backend/
│   ├── __init__.py
│   ├── database.py
│   └── expense_manager.py
│
├── qml/
│   ├── Main.qml
│   │
│   └── components/
│       ├── ExpenseForm.qml
│       ├── ExpenseList.qml
│       └── SummaryCard.qml
│
├── assets/
│
├── .gitignore
│
└── venv/
```

---

# Screenshots

## Dashboard

Displays:

* Total Spending
* Transactions Count
* Top Category
* Average Expense
* Budget Tracking

## Expense History

Displays:

* Search Bar
* Category Filters
* Sort Dropdown
* Edit Expense
* Delete Expense

## Analytics

Displays:

* Category Distribution
* Spending Breakdown
* CSV Export

---

# Installation

## Clone Repository

```bash
git clone https://github.com/eshanbhange/ExpenseTracker.git
cd ExpenseTracker
```

---

## Create Virtual Environment

```bash
python3 -m venv venv
```

---

## Activate Virtual Environment

### Linux / Ubuntu

```bash
source venv/bin/activate
```

### Windows

```bash
venv\Scripts\activate
```

---

## Install Dependencies

```bash
pip install -r requirements.txt
```

---

## Run Application

```bash
python main.py
```

---

# Database

The application automatically creates:

```text
expenses.db
```

and initializes:

```sql
expenses
```

table automatically.

No manual setup required.

---

# CSV Export

Click:

```text
📥 Export CSV
```

to generate:

```text
expenses_export.csv
```

containing:

* Title
* Category
* Amount
* Date

---

# Budget Tracking

Users can:

* Set a monthly budget
* Monitor spending progress
* Receive warnings when nearing the budget
* Get alerts when the budget is exceeded

Example:

```text
₹ 8,500 / ₹ 10,000
⚠ Approaching Limit
```

```text
₹ 12,000 / ₹ 10,000
🚨 Budget Exceeded
```

---

# Current Features Overview

| Feature            | Status |
| ------------------ | ------ |
| Add Expense        | ✅      |
| Edit Expense       | ✅      |
| Delete Expense     | ✅      |
| Search Expense     | ✅      |
| Category Filter    | ✅      |
| Sorting            | ✅      |
| Dashboard Cards    | ✅      |
| Budget Tracking    | ✅      |
| Budget Alerts      | ✅      |
| Category Analytics | ✅      |
| CSV Export         | ✅      |
| SQLite Storage     | ✅      |
| Dark Theme UI      | ✅      |

---

# Future Roadmap

## Analytics

* Monthly Spending Charts
* Interactive Graphs
* Expense Trends

## Reporting

* PDF Export
* Excel Export
* Monthly Reports

## Productivity

* Recurring Expenses
* Notifications
* Spending Insights

## Enterprise Features

* Multi-user Accounts
* Authentication
* Cloud Synchronization
* Online Backup

---

# Author

**Eshan Bhange**

Cybersecurity Student | Web Developer | Software Developer

Interested in:

* Cyber Security
* Cloud Security
* Desktop Application Development
* Full Stack Development

---

# License

This project is licensed under the MIT License.

