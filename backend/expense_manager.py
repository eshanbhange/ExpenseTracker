"""
expense_manager.py
Exposes Python methods and signals to QML via PySide6 Q_INVOKABLE / Signal.
"""

import csv
from PySide6.QtCore import QObject, Signal, Slot
from backend.database import get_connection, init_db
import json



class ExpenseManager(QObject):
    # Signals that QML can connect to
    expensesChanged = Signal()        # list of expenses changed
    summaryChanged  = Signal()        # totals/category summary changed
    errorOccurred   = Signal(str)     # validation / DB errors

    def __init__(self, parent=None):
        super().__init__(parent)
        init_db()                     # ensure DB + table exist on startup

    # ------------------------------------------------------------------ #
    #  QML-callable methods                                                #
    # ------------------------------------------------------------------ #

    @Slot(str, str, str, str, result=bool)
    def addExpense(self, title: str, category: str, amount_str: str, date: str) -> bool:
        """Validate inputs, insert a row, emit signals. Returns True on success."""
        title    = title.strip()
        category = category.strip()
        date     = date.strip()

        if not title:
            self.errorOccurred.emit("Title cannot be empty.")
            return False
        if not category:
            self.errorOccurred.emit("Please select a category.")
            return False
        if not date:
            self.errorOccurred.emit("Please pick a date.")
            return False

        try:
            amount = float(amount_str)
            if amount <= 0:
                raise ValueError
        except ValueError:
            self.errorOccurred.emit("Amount must be a positive number.")
            return False

        try:
            with get_connection() as conn:
                conn.execute(
                    "INSERT INTO expenses (title, category, amount, date) VALUES (?,?,?,?)",
                    (title, category, amount, date)
                )
                conn.commit()
        except Exception as exc:
            self.errorOccurred.emit(f"Database error: {exc}")
            return False

        self.expensesChanged.emit()
        self.summaryChanged.emit()
        return True

    @Slot(int, result=bool)
    def deleteExpense(self, expense_id: int) -> bool:
        """Delete an expense by id. Returns True on success."""
        try:
            with get_connection() as conn:
                conn.execute("DELETE FROM expenses WHERE id = ?", (expense_id,))
                conn.commit()
        except Exception as exc:
            self.errorOccurred.emit(f"Database error: {exc}")
            return False

        self.expensesChanged.emit()
        self.summaryChanged.emit()
        return True
    
    @Slot(int, str, str, str, str, result=bool)
    def updateExpense(self, expense_id: int, title: str, category: str, amount_str: str, date: str) -> bool:
        """Update an existing expense."""

        title = title.strip()
        category = category.strip()
        date = date.strip()

        if not title:
            self.errorOccurred.emit("Title cannot be empty.")
            return False

        if not category:
            self.errorOccurred.emit("Please select a category.")
            return False

        if not date:
            self.errorOccurred.emit("Please pick a date.")
            return False

        try:
            amount = float(amount_str)

            if amount <= 0:
                raise ValueError

        except ValueError:
            self.errorOccurred.emit("Amount must be a positive number.")
            return False

        try:
            with get_connection() as conn:
                conn.execute(
                    """
                    UPDATE expenses
                    SET title = ?,
                        category = ?,
                        amount = ?,
                        date = ?
                    WHERE id = ?
                    """,
                    (
                        title,
                        category,
                        amount,
                        date,
                        expense_id
                    )
                )

                conn.commit()

        except Exception as exc:
            self.errorOccurred.emit(f"Database error: {exc}")
            return False

        self.expensesChanged.emit()
        self.summaryChanged.emit()

        return True
    


    @Slot(result=bool)
    def exportCSV(self) -> bool:
        try:
            with get_connection() as conn:
                rows = conn.execute(
                    """
                    SELECT title, category, amount, date
                    FROM expenses
                    ORDER BY date DESC
                    """
                ).fetchall()

            with open("expenses_export.csv", "w", newline="") as file:
                writer = csv.writer(file)

                writer.writerow([
                    "Title",
                    "Category",
                    "Amount",
                    "Date"
                ])

                for row in rows:
                    writer.writerow([
                        row["title"],
                        row["category"],
                        row["amount"],
                        row["date"]
                    ])

            return True

        except Exception as exc:
            self.errorOccurred.emit(str(exc))
            return False




    @Slot(result=str)
    def getExpenses(self) -> str:
        """Return all expenses as a JSON string (newest first)."""
        try:
            with get_connection() as conn:
                rows = conn.execute(
                    "SELECT id, title, category, amount, date FROM expenses ORDER BY date DESC, id DESC"
                ).fetchall()
            data = [dict(r) for r in rows]
            return json.dumps(data)
        except Exception as exc:
            self.errorOccurred.emit(f"Database error: {exc}")
            return "[]"

    @Slot(result=str)
    def getSummary(self) -> str:
        """Return totals and per-category sums as JSON."""
        try:
            with get_connection() as conn:
                total_row = conn.execute("SELECT COALESCE(SUM(amount), 0) AS total FROM expenses").fetchone()
                cat_rows  = conn.execute(
                    "SELECT category, SUM(amount) AS total FROM expenses GROUP BY category ORDER BY total DESC"
                ).fetchall()

            summary = {
                "total":      round(total_row["total"], 2),
                "categories": [{"category": r["category"], "total": round(r["total"], 2)} for r in cat_rows]
            }
            return json.dumps(summary)
        except Exception as exc:
            self.errorOccurred.emit(f"Database error: {exc}")
            return json.dumps({"total": 0, "categories": []})