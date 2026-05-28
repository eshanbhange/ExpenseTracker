"""
main.py — Entry point for Expense Tracker
Registers ExpenseManager as a QML context property, then loads Main.qml.
"""

import sys
import os

# Ensure project root is on the path so 'backend' package is importable
sys.path.insert(0, os.path.dirname(__file__))

from PySide6.QtGui     import QGuiApplication
from PySide6.QtQml     import QQmlApplicationEngine
from PySide6.QtCore    import QUrl

from backend.expense_manager import ExpenseManager


def main():
    app    = QGuiApplication(sys.argv)
    app.setApplicationName("Expense Tracker")
    app.setOrganizationName("ExpenseTracker")

    engine  = QQmlApplicationEngine()
    manager = ExpenseManager()

    # Expose the Python object to every QML file as "expenseManager"
    engine.rootContext().setContextProperty("expenseManager", manager)

    qml_file = os.path.join(os.path.dirname(__file__), "qml", "Main.qml")
    engine.load(QUrl.fromLocalFile(qml_file))

    if not engine.rootObjects():
     print("QML FAILED TO LOAD")
     sys.exit(-1)

    sys.exit(app.exec())


if __name__ == "__main__":
    main()