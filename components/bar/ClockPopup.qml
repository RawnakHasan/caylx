pragma ComponentBehavior: Bound

import Quickshell
import QtQuick.Layouts
import QtQuick

PopupWindow {
    id: popup
    property real margin: 5

    anchor.window: panel
    anchor.rect.x: panel.width / 2 - implicitWidth / 2
    anchor.rect.y: panel.height + 5
    implicitHeight: 200
    implicitWidth: 400
    visible: false
    color: "transparent"

    property date currentDate: new Date()
    property int currentMonth: currentDate.getMonth()
    property int currentYear: currentDate.getFullYear()

    function getDaysInMonth(month, year) {
        return new Date(year, month + 1, 0).getDate();
    }

    function getFirstDayOfMonth(month, year) {
        return new Date(year, month, 1).getDay();
    }

    Rectangle {
        id: popupRect
        anchors.centerIn: parent
        radius: 20
        height: parent.height
        width: popup.visible ? parent.width : 0

        Rectangle {
            implicitHeight: parent.height - popup.margin * 2
            implicitWidth: parent.width - popup.margin * 2
            anchors.centerIn: parent
            radius: 15
            Column {
                anchors.fill: parent
                spacing: 10
                Text {
                    text: Qt.formatDate(new Date(popup.currentYear, popup.currentMonth), "MMMM yyyy")
                    font.pixelSize: 20
                    font.bold: true
                }

                GridLayout {
                    columns: 7
                    columnSpacing: 5

                    Repeater {
                        id: weekName
                        model: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
                        Text {
                            required property string modelData
                            text: modelData
                            font.bold: true
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                }

                GridLayout {
                    columns: 7
                    rowSpacing: 5
                    columnSpacing: 5

                    Repeater {
                        id: calendar
                        property var index
                        model: {
                            const firstDay = popup.getFirstDayOfMonth(popup.currentMonth, popup.currentYear);
                            const daysInMonth = popup.getDaysInMonth(popup.currentMonth, popup.currentYear);
                            return firstDay + daysInMonth;
                        }

                        delegate: Rectangle {
                            required property real index
                            width: 40
                            height: 40
                            radius: 20

                            property int day: index - popup.getFirstDayOfMonth(popup.currentMonth, popup.currentYear) + 1
                            property bool isValidDay: day > 0 && day <= popup.getDaysInMonth(popup.currentMonth, popup.currentYear)
                            property bool isToday: isValidDay && day === popup.currentDate.getDate() && popup.currentMonth === popup.currentDate.getMonth() && currentYear === currentDate.getFullYear()

                            color: isToday ? "lightblue" : "transparent"
                            border.color: isValidDay ? "#e0e0e0" : "transparent"

                            Text {
                                anchors.centerIn: parent
                                text: parent.isValidDay ? parent.day : ""
                                font.bold: parent.isToday
                            }

                            MouseArea {
                                anchors.fill: parent
                                enabled: parent.isValidDay
                                cursorShape: Qt.PointingHandCursor
                                onClicked: console.log("Selected:", parent.day)
                            }
                        }
                    }
                }
            }
        }

        // Animation
        transformOrigin: Item.Center
        clip: true
        Behavior on width {
            NumberAnimation {
                duration: 250
                easing.type: Easing.OutCubic
            }
        }
    }
}
