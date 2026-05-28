// SummaryCard.qml
// Displays total spending and a per-category breakdown.

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    color: "#1a1d2e"
    radius: 16

    // ── properties set by parent ──────────────────────────────────────────
    property real   totalAmount:  0
    property var    categoryData: []   // [{category, total}, ...]

    // Category colours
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

    // ── layout ───────────────────────────────────────────────────────────
    ColumnLayout {
        anchors { fill: parent; margins: 24 }
        spacing: 16

        // ── Total card ───────────────────────────────────────────────────
        Rectangle {
            Layout.fillWidth: true
            height: 96
            radius: 14
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#312e81" }
                GradientStop { position: 1.0; color: "#4c1d95" }
            }

            ColumnLayout {
                anchors { fill: parent; leftMargin: 20; topMargin: 12; bottomMargin: 12 }
                spacing: 4

                Text {
                    text: "Total Spending"
                    color: "#c4b5fd"
                    font { pixelSize: 12; weight: Font.Medium }
                }

                Text {
                    text: "₹ " + root.totalAmount.toFixed(2)
                    color: "white"
                    font { pixelSize: 28; weight: Font.Bold; family: "Segoe UI" }

                    // Animate when value changes
                    Behavior on text {
                        SequentialAnimation {
                            NumberAnimation { target: totalText; property: "opacity"; to: 0; duration: 80 }
                            NumberAnimation { target: totalText; property: "opacity"; to: 1; duration: 150 }
                        }
                    }
                    id: totalText
                }
            }

            // Decorative circle
            Rectangle {
                anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: -20 }
                width: 90; height: 90; radius: 45
                color: "#ffffff10"
            }
            Rectangle {
                anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 10 }
                width: 60; height: 60; radius: 30
                color: "#ffffff0a"
            }
        }

        // ── Category header ──────────────────────────────────────────────
        Text {
            text: "By Category"
            color: "#94a3b8"
            font { pixelSize: 12; weight: Font.Medium }
        }

        // ── Category list ────────────────────────────────────────────────
        ListView {
            id: catList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 8
            model: root.categoryData

            delegate: Rectangle {
                width: catList.width
                height: 62
                radius: 10
                color: "#252840"
                border.color: "#2d3154"
                border.width: 1

                // Coloured left accent bar
                Rectangle {
                    width: 4; height: parent.height - 16
                    radius: 2
                    anchors { left: parent.left; leftMargin: 0; verticalCenter: parent.verticalCenter }
                    color: root.categoryColor(modelData.category)
                }

                RowLayout {
                    anchors { fill: parent; leftMargin: 18; rightMargin: 16; topMargin: 10; bottomMargin: 10 }
                    spacing: 10

                    Text {
                        text: root.categoryIcon(modelData.category)
                        font.pixelSize: 20
                    }

                    ColumnLayout {
                        spacing: 2; Layout.fillWidth: true
                        Text {
                            text: modelData.category
                            color: "#e2e8f0"
                            font { pixelSize: 13; weight: Font.SemiBold }
                        }

                        // Progress bar proportional to total
                        Rectangle {
                            Layout.fillWidth: true
                            height: 4; radius: 2
                            color: "#2d3154"
                            Rectangle {
                                width: root.totalAmount > 0
                                       ? parent.width * (modelData.total / root.totalAmount)
                                       : 0
                                height: parent.height; radius: 2
                                color: root.categoryColor(modelData.category)
                                Behavior on width { NumberAnimation { duration: 400; easing.type: Easing.OutCubic } }
                            }
                        }
                    }

                    Text {
                        text: "₹ " + modelData.total.toFixed(2)
                        color: root.categoryColor(modelData.category)
                        font { pixelSize: 13; weight: Font.Bold }
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }

            // Empty state
            Text {
                anchors.centerIn: parent
                text: "No expenses yet"
                color: "#475569"
                font.pixelSize: 14
                visible: root.categoryData.length === 0
            }
        }
    }
}
