import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "components"

ApplicationWindow {
    id: appWindow
    visible: true
    minimumWidth:  1100
    minimumHeight: 720
    width:  1280
    height: 800
    title:  "Expense Tracker"
    color:  "#0f1120"

    // ── State ─────────────────────────────────────────────────────────────
    property var  expenseList:  []
    property real totalAmount:  0
    property var  categoryData: []

    // ── Load/refresh data from backend ───────────────────────────────────
    function refreshAll() {
        var rawExpenses = expenseManager.getExpenses()
        expenseList = JSON.parse(rawExpenses)

        var rawSummary  = expenseManager.getSummary()
        var summary     = JSON.parse(rawSummary)
        totalAmount     = summary.total
        categoryData    = summary.categories
    }

    // Load on startup
    Component.onCompleted: refreshAll()

    // Re-load whenever backend emits these signals
    Connections {
        target: expenseManager
        function onExpensesChanged() { refreshAll() }
        function onSummaryChanged()  { refreshAll() }
    }

    // ── Toast notification ───────────────────────────────────────────────
    Rectangle {
        id: toast
        anchors { bottom: parent.bottom; horizontalCenter: parent.horizontalCenter; bottomMargin: 30 }
        width: toastText.implicitWidth + 40; height: 44; radius: 22
        color: "#1e2235"
        border.color: "#6366f1"; border.width: 1
        opacity: 0
        z: 100

        Text {
            id: toastText
            anchors.centerIn: parent
            text: ""
            color: "#e2e8f0"
            font.pixelSize: 13
        }

        function show(msg) {
            toastText.text = msg
            toastAnim.restart()
        }

        SequentialAnimation {
            id: toastAnim
            NumberAnimation { target: toast; property: "opacity"; to: 1;   duration: 200 }
            PauseAnimation  { duration: 1800 }
            NumberAnimation { target: toast; property: "opacity"; to: 0;   duration: 300 }
        }
    }

    // Show toast on expense added (detected via list length change)
    Connections {
        target: expenseManager
        function onExpensesChanged() { toast.show("✓ Expense saved") }
    }

    // ── Root layout ───────────────────────────────────────────────────────
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // ── Top navigation bar ─────────────────────────────────────────
        Rectangle {
            Layout.fillWidth: true
            height: 60
            color: "#13162a"
            // Bottom shadow line
            Rectangle { anchors.bottom: parent.bottom; width: parent.width; height: 1; color: "#1e2235" }

            RowLayout {
                anchors { fill: parent; leftMargin: 28; rightMargin: 28 }
                spacing: 14

                // Logo mark
                Rectangle {
                    width: 36; height: 36; radius: 10
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: "#6366f1" }
                        GradientStop { position: 1.0; color: "#8b5cf6" }
                    }
                    Text { anchors.centerIn: parent; text: "₹"; color: "white"; font { pixelSize: 18; weight: Font.Bold } }
                }

                Text {
                    text: "Expense Tracker"
                    color: "#e2e8f0"
                    font { pixelSize: 18; weight: Font.Bold; family: "Segoe UI" }
                }

                // Subtle tagline
                Text {
                    text: "· personal finance"
                    color: "#334155"
                    font { pixelSize: 13 }
                }

                Item { Layout.fillWidth: true }

                // Date badge
                Rectangle {
                    height: 30; width: dateText.implicitWidth + 20; radius: 8
                    color: "#1e2235"
                    Text {
                        id: dateText
                        anchors.centerIn: parent
                        text: Qt.formatDate(new Date(), "ddd, d MMM yyyy")
                        color: "#64748b"
                        font.pixelSize: 12
                    }
                }
            }
        }

        // ── Main content area (3 columns) ──────────────────────────────
        RowLayout {
            Layout.fillWidth:  true
            Layout.fillHeight: true
            spacing: 0

            // Column 1 — Add Expense form  (280 px)
            Rectangle {
                Layout.preferredWidth: 300
                Layout.fillHeight: true
                color: "#0f1120"

                ExpenseForm {
                    anchors { fill: parent; margins: 16 }
                    onExpenseAdded: { /* refreshAll is called by signal */ }
                }
            }

            // Vertical divider
            Rectangle { width: 1; Layout.fillHeight: true; color: "#1e2235" }

            // Column 2 — Expense list  (fills remaining space)
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "#0f1120"

                ExpenseList {
                    anchors { fill: parent; margins: 16 }
                    expenses: appWindow.expenseList
                }
            }

            // Vertical divider
            Rectangle { width: 1; Layout.fillHeight: true; color: "#1e2235" }

            // Column 3 — Summary  (280 px)
            Rectangle {
                Layout.preferredWidth: 300
                Layout.fillHeight: true
                color: "#0f1120"

                SummaryCard {
                    anchors { fill: parent; margins: 16 }
                    totalAmount:  appWindow.totalAmount
                    categoryData: appWindow.categoryData
                }
            }
        }
    }
}
