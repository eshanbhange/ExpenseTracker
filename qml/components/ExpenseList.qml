// ExpenseList.qml
// Shows all expenses in a scrollable list. Each row has a delete button.

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    color: "#1a1d2e"
    radius: 16

    // ── property: list of expense objects ────────────────────────────────
    property var expenses: []
    property string searchText: ""
    property string selectedCategory: "All"
    property string sortMode: "Newest First"
    property int editExpenseId: -1

    function categoryColor(cat) {
        var map = {
            "Food":          "#f59e0b",
            "Travel":        "#06b6d4",
            "Shopping":      "#ec4899",
            "Bills":         "#f87171",
            "Entertainment": "#a78bfa",
            "Other":         "#6ee7b7"
        }
        return map[cat] || "#94a3b8"
    }

    function categoryIcon(cat) {
        var icons = {
            "Food": "🍔", "Travel": "✈️", "Shopping": "🛍️",
            "Bills": "📄", "Entertainment": "🎬", "Other": "💡"
        }
        return icons[cat] || "💡"
    }
    function filteredExpenses() {

    var result = expenses.filter(function(expense) {

        var matchesSearch =
                searchText === "" ||
                expense.title.toLowerCase().includes(searchText.toLowerCase())

        var matchesCategory =
                selectedCategory === "All" ||
                expense.category === selectedCategory

        return matchesSearch && matchesCategory
    })

    if (sortMode === "Oldest First") {
        result.sort(function(a,b){
            return a.id - b.id
        })
    }

    else if (sortMode === "Highest Amount") {
        result.sort(function(a,b){
            return b.amount - a.amount
        })
    }

    else if (sortMode === "Lowest Amount") {
        result.sort(function(a,b){
            return a.amount - b.amount
        })
    }

    else if (sortMode === "A-Z") {
        result.sort(function(a,b){
            return a.title.localeCompare(b.title)
        })
    }

    else if (sortMode === "Z-A") {
        result.sort(function(a,b){
            return b.title.localeCompare(a.title)
        })
    }

    else {
        result.sort(function(a,b){
            return b.id - a.id
        })
    }

    return result
}
    // ── layout ───────────────────────────────────────────────────────────
    ColumnLayout {
        anchors { fill: parent; margins: 24 }
        spacing: 16

        // Header row
        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "Expense History"
                font { pixelSize: 20; weight: Font.Bold; family: "Segoe UI" }
                color: "#e2e8f0"
            }
            Item { Layout.fillWidth: true }
            Rectangle {
                width: countBadge.implicitWidth + 20
                height: 26; radius: 13
                color: "#252840"
                Text {
                    id: countBadge
                    anchors.centerIn: parent
                    text: root.filteredExpenses().length + " items"
                    color: "#94a3b8"
                    font.pixelSize: 12
                }
            }
        }

        // Divider
        Rectangle { Layout.fillWidth: true; height: 1; color: "#2d3154" }
    TextField {
    Layout.fillWidth: true
    placeholderText: "🔍 Search expenses..."
    color: "#e2e8f0"

    onTextChanged: {
        root.searchText = text
    }

    background: Rectangle {
        color: "#252840"
        radius: 10
        border.color: "#2d3154"
    }
}
    RowLayout {
    Layout.fillWidth: true
    spacing: 6

    Repeater {
        model: ["All","Food","Travel","Shopping","Bills","Entertainment","Other"]

        Button {
            text: modelData

            checkable: true
            checked: root.selectedCategory === modelData

            onClicked: {
                root.selectedCategory = modelData
            }

            background: Rectangle {
                radius: 8
                color: checked ? "#6366f1" : "#252840"
            }

            contentItem: Text {
                text: parent.text
                color: "#e2e8f0"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
    }
}
    RowLayout {
    Layout.fillWidth: true
    spacing: 10

    Text {
        text: "Sort By:"
        color: "#94a3b8"
        font.pixelSize: 12
    }

    ComboBox {
        id: sortBox
        width: 180

        model: [
            "Newest First",
            "Oldest First",
            "Highest Amount",
            "Lowest Amount",
            "A-Z",
            "Z-A"
        ]

        onCurrentTextChanged: {
            root.sortMode = currentText
        }

        background: Rectangle {
            color: "#252840"
            radius: 8
            border.color: "#2d3154"
        }
    }
}
        // List
        ListView {
            id: expenseList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 8
            model: root.filteredExpenses()

            // Smooth scroll
            ScrollBar.vertical: ScrollBar {
                policy: ScrollBar.AsNeeded
                contentItem: Rectangle {
                    implicitWidth: 4
                    radius: 2
                    color: "#6366f1"
                    opacity: parent.pressed ? 1.0 : 0.5
                }
            }

            delegate: Rectangle {
                id: expenseRow
                width: expenseList.width - 4     // leave space for scrollbar
                height: 72
                radius: 12
                color: deleteHover.containsMouse ? "#2a1a1a" : "#252840"
                border.color: deleteHover.containsMouse ? "#f87171" : "#2d3154"
                border.width: 1

                Behavior on color { ColorAnimation { duration: 150 } }
                Behavior on border.color { ColorAnimation { duration: 150 } }

                // Entrance animation
                opacity: 0
                Component.onCompleted: {
                    entranceAnim.start()
                }
                NumberAnimation {
                    id: entranceAnim
                    target: expenseRow
                    property: "opacity"
                    from: 0; to: 1
                    duration: 300
                    easing.type: Easing.OutCubic
                }

                // Coloured left accent
                Rectangle {
                    width: 4; height: parent.height - 16; radius: 2
                    anchors { left: parent.left; verticalCenter: parent.verticalCenter }
                    color: root.categoryColor(modelData.category)
                }

                RowLayout {
                    anchors { fill: parent; leftMargin: 18; rightMargin: 12; topMargin: 10; bottomMargin: 10 }
                    spacing: 12

                    // Icon circle
                    Rectangle {
                        width: 44; height: 44; radius: 22
                        color: root.categoryColor(modelData.category) + "22"
                        Text {
                            anchors.centerIn: parent
                            text: root.categoryIcon(modelData.category)
                            font.pixelSize: 20
                        }
                    }

                    // Text block
                    ColumnLayout {
                        spacing: 3; Layout.fillWidth: true
                        Text {
                            text: modelData.title
                            color: "#e2e8f0"
                            font { pixelSize: 14; weight: Font.SemiBold }
                            elide: Text.ElideRight
                            Layout.fillWidth: true
                        }
                        RowLayout {
                            spacing: 8
                            Rectangle {
                                width: catLabel.implicitWidth + 14; height: 18; radius: 9
                                color: root.categoryColor(modelData.category) + "33"
                                Text {
                                    id: catLabel
                                    anchors.centerIn: parent
                                    text: modelData.category
                                    color: root.categoryColor(modelData.category)
                                    font { pixelSize: 11; weight: Font.Medium }
                                }
                            }
                            Text {
                                text: modelData.date
                                color: "#64748b"
                                font.pixelSize: 11
                            }
                        }
                    }

                    // Amount
                    Text {
                        text: "₹ " + parseFloat(modelData.amount).toFixed(2)
                        color: "#e2e8f0"
                        font { pixelSize: 15; weight: Font.Bold }
                        horizontalAlignment: Text.AlignRight
                    }
// Edit button
Rectangle {
    id: editBtn
    width: 34
    height: 34
    radius: 8
    color: editHover.containsMouse ? "#6366f1" : "#2d3154"

    Behavior on color {
        ColorAnimation { duration: 120 }
    }

    Text {
        anchors.centerIn: parent
        text: "✎"
        color: "white"
        font.pixelSize: 13
        font.bold: true
    }

    MouseArea {
        id: editHover
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            editExpenseId = modelData.id
            editTitle.text = modelData.title
            editAmount.text = modelData.amount
            editDate.text = modelData.date

            var categories = [
                "Food",
                "Travel",
                "Shopping",
                "Bills",
                "Entertainment",
                "Other"
            ]

            editCategory.currentIndex =
                categories.indexOf(modelData.category)

            editPopup.open()
        }
    }
}
                    // Delete button
                    Rectangle {
                        id: deleteBtn
                        width: 34; height: 34; radius: 8
                        color: deleteHover.containsMouse ? "#f87171" : "#2d3154"
                        Behavior on color { ColorAnimation { duration: 120 } }

                        Text {
                            anchors.centerIn: parent
                            text: "✕"
                            color: deleteHover.containsMouse ? "white" : "#64748b"
                            font { pixelSize: 13; weight: Font.Bold }
                            Behavior on color { ColorAnimation { duration: 120 } }
                        }

                        MouseArea {
                            id: deleteHover
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                expenseManager.deleteExpense(modelData.id)
                            }
                        }
                    }
                }
            }

            // Empty state
            Item {
                anchors.centerIn: parent
                visible: root.expenses.length === 0
                width: 200; height: 120

                ColumnLayout {
                    anchors.centerIn: parent
                    spacing: 10
                    Text { text: "💸"; font.pixelSize: 40; Layout.alignment: Qt.AlignHCenter }
                    Text {
                        text: "No expenses recorded"
                        color: "#475569"
                        font.pixelSize: 14
                        Layout.alignment: Qt.AlignHCenter
                    }
                    Text {
                        text: "Add your first expense using the form"
                        color: "#334155"
                        font.pixelSize: 12
                        Layout.alignment: Qt.AlignHCenter
                    }
                }
            }
        }
    }Popup {
    id: editPopup

    modal: true
    focus: true

    width: 420
    height: 380

    anchors.centerIn: Overlay.overlay

    background: Rectangle {
        color: "#1a1d2e"
        radius: 16
        border.color: "#2d3154"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 12

        Text {
            text: "Edit Expense"
            color: "#e2e8f0"
            font.pixelSize: 20
            font.bold: true
        }

        TextField {
            id: editTitle
            Layout.fillWidth: true
            placeholderText: "Title"
        }

        ComboBox {
            id: editCategory
            Layout.fillWidth: true

            model: [
                "Food",
                "Travel",
                "Shopping",
                "Bills",
                "Entertainment",
                "Other"
            ]
        }

        TextField {
            id: editAmount
            Layout.fillWidth: true
            placeholderText: "Amount"
        }

        TextField {
            id: editDate
            Layout.fillWidth: true
            placeholderText: "YYYY-MM-DD"
        }

        Item {
            Layout.fillHeight: true
        }

        RowLayout {
            Layout.fillWidth: true

            Button {
                text: "Cancel"

                onClicked: {
                    editPopup.close()
                }
            }

            Item {
                Layout.fillWidth: true
            }

            Button {
                text: "Save Changes"

                onClicked: {

                    var success =
                            expenseManager.updateExpense(
                                editExpenseId,
                                editTitle.text,
                                editCategory.currentText,
                                editAmount.text,
                                editDate.text
                            )

                    if (success) {
                        editPopup.close()
                    }
                }
            }
        }
    }
}
}
