# Expense Tracker Desktop Application

A modern desktop Expense Tracker application built using **PySide6**, **Qt/QML**, and **SQLite**.
This project provides a clean dark-themed UI for managing daily expenses with real-time summaries and persistent local storage.

---

# Features

* Add daily expenses
* Delete expenses
* Category-wise expense tracking
* Total spending summary
* SQLite local database storage
* Modern responsive QML UI
* Real-time updates using Qt signals/slots
* Smooth animations and dark theme
* Validation for invalid input fields

---

# Tech Stack

## Frontend

* Qt Quick / QML
* Qt Quick Controls
* JavaScript inside QML

## Backend

* Python
* PySide6

## Database

* SQLite3

---

# Categories Included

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
└── venv/
```

---

# Installation & Setup

## 1. Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/ExpenseTracker.git
cd ExpenseTracker
```

---

## 2. Create Virtual Environment

```bash
python3 -m venv venv
```

---

## 3. Activate Virtual Environment

### Ubuntu/Linux

```bash
source venv/bin/activate
```

---

## 4. Install Dependencies

```bash
pip install -r requirements.txt
```

---

## 5. Run Application

```bash
python main.py
```

---

# Database

The application automatically creates:

* `expenses.db`
* `expenses` table

No manual database setup is required.

---

# UI Components

## ExpenseForm.qml

Handles:

* Expense title
* Category selection
* Amount input
* Date input
* Validation

## ExpenseList.qml

Displays:

* Scrollable expense history
* Expense details
* Delete functionality

## SummaryCard.qml

Shows:

* Total spending
* Category-wise summaries
* Animated progress bars

---

# Backend Logic

## database.py

Responsible for:

* SQLite connection
* Database initialization
* Table creation

## expense_manager.py

Handles:

* Adding expenses
* Deleting expenses
* Fetching expense data
* Generating summaries
* Communicating with QML using signals/slots

---

# Requirements

```text
PySide6>=6.5.0
```

---

# Screenshots

Add screenshots of the application here.

---

# Future Improvements

* Monthly analytics
* Charts and graphs
* Export to CSV/PDF
* Budget goals
* Notifications/reminders
* User authentication
* Cloud sync

---

# Author

Eshan Bhange

---

# License

This project is open-source and available under the MIT License.
