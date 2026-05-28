// ExpenseForm.qml
// Input form: title, category, amount, date — with validation feedback.

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    color: "#1a1d2e"
    radius: 16

    // ── signals ──────────────────────────────────────────────────────────
    signal expenseAdded()

    // ── internal helpers ─────────────────────────────────────────────────
    readonly property var categories: ["Food","Travel","Shopping","Bills","Entertainment","Other"]

    // Category icon map
    function categoryIcon(cat) {
        var icons = {
            "Food": "🍔", "Travel": "✈️", "Shopping": "🛍️",
            "Bills": "📄", "Entertainment": "🎬", "Other": "💡"
        }
        return icons[cat] || "💡"
    }

    function todayString() {
        var d = new Date()
        var mm = String(d.getMonth()+1).padStart(2,'0')
        var dd = String(d.getDate()).padStart(2,'0')
        return d.getFullYear() + "-" + mm + "-" + dd
    }

    function clearForm() {
        titleField.text    = ""
        amountField.text   = ""
        dateField.text     = todayString()
        categoryBox.currentIndex = 0
        errorLabel.text    = ""
    }

    function submitExpense() {
        errorLabel.text = ""
        var ok = expenseManager.addExpense(
            titleField.text,
            categoryBox.currentText,
            amountField.text,
            dateField.text
        )
        if (ok) {
            clearForm()
            root.expenseAdded()
        }
    }

    // ── error from backend ───────────────────────────────────────────────
    Connections {
        target: expenseManager
        function onErrorOccurred(msg) { errorLabel.text = msg }
    }

    // ── layout ───────────────────────────────────────────────────────────
    ColumnLayout {
        anchors { fill: parent; margins: 24 }
        spacing: 16

        // Header
        Text {
            text: "Add Expense"
            font { pixelSize: 20; weight: Font.Bold; family: "Segoe UI" }
            color: "#e2e8f0"
        }

        // Divider
        Rectangle { Layout.fillWidth: true; height: 1; color: "#2d3154" }

        // Title
        ColumnLayout { spacing: 6; Layout.fillWidth: true
            Text { text: "Title"; color: "#94a3b8"; font.pixelSize: 12; font.weight: Font.Medium }
            TextField {
                id: titleField
                Layout.fillWidth: true
                placeholderText: "e.g. Lunch at café"
                color: "#e2e8f0"
                placeholderTextColor: "#475569"
                font.pixelSize: 14
                background: Rectangle {
                    color: "#252840"
                    radius: 10
                    border.color: titleField.activeFocus ? "#6366f1" : "#2d3154"
                    border.width: titleField.activeFocus ? 2 : 1
                    Behavior on border.color { ColorAnimation { duration: 150 } }
                }
                leftPadding: 14; rightPadding: 14
                Keys.onReturnPressed: submitExpense()
            }
        }

        // Category
        ColumnLayout { spacing: 6; Layout.fillWidth: true
            Text { text: "Category"; color: "#94a3b8"; font.pixelSize: 12; font.weight: Font.Medium }
            ComboBox {
                id: categoryBox
                model: root.categories
                Layout.fillWidth: true
                font.pixelSize: 14

                contentItem: Text {
                    leftPadding: 14
                    text: root.categoryIcon(categoryBox.currentText) + "  " + categoryBox.currentText
                    color: "#e2e8f0"
                    font: categoryBox.font
                    verticalAlignment: Text.AlignVCenter
                }

                background: Rectangle {
                    color: "#252840"
                    radius: 10
                    border.color: categoryBox.down ? "#6366f1" : "#2d3154"
                    border.width: categoryBox.down ? 2 : 1
                }

                delegate: ItemDelegate {
                    width: categoryBox.width
                    contentItem: Text {
                        text: root.categoryIcon(modelData) + "  " + modelData
                        color: "#e2e8f0"
                        font.pixelSize: 14
                        leftPadding: 14
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        color: hovered ? "#2d3154" : "#1e2235"
                    }
                    height: 44
                }

                popup: Popup {
                    y: categoryBox.height + 4
                    width: categoryBox.width
                    implicitHeight: contentItem.implicitHeight + 8
                    padding: 0
                    contentItem: ListView {
                        clip: true
                        implicitHeight: contentHeight
                        model: categoryBox.delegateModel
                        ScrollIndicator.vertical: ScrollIndicator {}
                    }
                    background: Rectangle {
                        color: "#1e2235"
                        radius: 10
                        border.color: "#2d3154"
                    }
                }
            }
        }

        // Amount
        ColumnLayout { spacing: 6; Layout.fillWidth: true
            Text { text: "Amount (₹)"; color: "#94a3b8"; font.pixelSize: 12; font.weight: Font.Medium }
            TextField {
                id: amountField
                Layout.fillWidth: true
                placeholderText: "0.00"
                inputMethodHints: Qt.ImhFormattedNumbersOnly
                color: "#e2e8f0"
                placeholderTextColor: "#475569"
                font.pixelSize: 14
                background: Rectangle {
                    color: "#252840"
                    radius: 10
                    border.color: amountField.activeFocus ? "#6366f1" : "#2d3154"
                    border.width: amountField.activeFocus ? 2 : 1
                    Behavior on border.color { ColorAnimation { duration: 150 } }
                }
                leftPadding: 14; rightPadding: 14
                Keys.onReturnPressed: submitExpense()
            }
        }

        // Date
        ColumnLayout { spacing: 6; Layout.fillWidth: true
            Text { text: "Date (YYYY-MM-DD)"; color: "#94a3b8"; font.pixelSize: 12; font.weight: Font.Medium }
            TextField {
                id: dateField
                Layout.fillWidth: true
                text: root.todayString()
                color: "#e2e8f0"
                font.pixelSize: 14
                background: Rectangle {
                    color: "#252840"
                    radius: 10
                    border.color: dateField.activeFocus ? "#6366f1" : "#2d3154"
                    border.width: dateField.activeFocus ? 2 : 1
                    Behavior on border.color { ColorAnimation { duration: 150 } }
                }
                leftPadding: 14; rightPadding: 14
                Keys.onReturnPressed: submitExpense()
            }
        }

        // Error label
        Text {
            id: errorLabel
            text: ""
            color: "#f87171"
            font.pixelSize: 12
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            visible: text.length > 0
        }

        // Spacer
        Item { Layout.fillHeight: true }

        // Submit button
        Button {
            id: submitBtn
            Layout.fillWidth: true
            height: 48
            text: "Add Expense"
            onClicked: submitExpense()

            background: Rectangle {
                radius: 12
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: submitBtn.pressed ? "#4338ca" : (submitBtn.hovered ? "#5b5ef4" : "#6366f1") }
                    GradientStop { position: 1.0; color: submitBtn.pressed ? "#6d28d9" : (submitBtn.hovered ? "#8b5cf6" : "#8b5cf6") }
                }
                Behavior on color { ColorAnimation { duration: 150 } }

                // Glow
                layer.enabled: submitBtn.hovered
                layer.effect: null
            }

            contentItem: Text {
                text: submitBtn.text
                color: "white"
                font { pixelSize: 15; weight: Font.SemiBold; family: "Segoe UI" }
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            // Scale animation on press
            scale: submitBtn.pressed ? 0.97 : 1.0
            Behavior on scale { NumberAnimation { duration: 100 } }
        }
    }
}
