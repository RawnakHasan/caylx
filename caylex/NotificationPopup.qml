pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.services
import qs.colors
import qs.components

PanelWindow {
    id: notifWindow

    property real containerWidth: 350
    property real cornerSize: 50
    property real margin: 10
    property real radius: 20
    property real innerRadius: 10

    // Dynamic height based on actual content + margins
    property real containerHeight: column.implicitHeight + margin * 2

    anchors {
        bottom: true
        right: true
    }

    visible: NotificationServer.notifications.values.length > 0

    color: "transparent"

    implicitWidth: notifWindow.containerWidth + notifWindow.cornerSize
    implicitHeight: notifWindow.containerHeight + notifWindow.cornerSize

    Rectangle {
        height: notifWindow.containerHeight
        width: notifWindow.containerWidth
        color: M3Colors.color.background
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        topLeftRadius: notifWindow.radius

        ColumnLayout {
            id: column
            anchors.centerIn: parent
            width: parent.width - notifWindow.margin * 2
            spacing: 10

            Repeater {
                model: NotificationServer.notifications.values.slice(0, 5)

                delegate: Rectangle {
                    id: data
                    required property var modelData

                    Layout.fillWidth: true
                    Layout.preferredHeight: notifContent.implicitHeight + 20

                    color: M3Colors.color.surface_container
                    radius: notifWindow.innerRadius
                    border.width: 2

                    RowLayout {
                        id: notifContent
                        anchors {
                            left: parent.left
                            right: parent.right
                            top: parent.top
                            margins: 10
                        }
                        spacing: 10

                        Image {
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 80
                            Layout.alignment: Qt.AlignTop
                            source: data.modelData.image || data.modelData.appIcon || ""
                            fillMode: Image.PreserveAspectFit
                            visible: data.modelData.image || data.modelData.appIcon
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4

                            Text {
                                Layout.fillWidth: true
                                text: data.modelData.appName
                                font.pixelSize: 10
                                font.bold: true
                                color: M3Colors.color.on_surface_variant
                            }

                            Text {
                                Layout.fillWidth: true
                                text: data.modelData.summary
                                font.pixelSize: 13
                                font.bold: true
                                color: M3Colors.color.on_surface
                                wrapMode: Text.WordWrap
                            }

                            Text {
                                Layout.fillWidth: true
                                text: data.modelData.body
                                font.pixelSize: 11
                                color: M3Colors.color.on_surface_variant
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                                visible: data.modelData.body !== ""
                            }
                        }

                        Rectangle {
                            Layout.preferredWidth: 24
                            Layout.preferredHeight: 24
                            Layout.alignment: Qt.AlignTop
                            radius: 12
                            color: M3Colors.color.error_container

                            Text {
                                anchors.centerIn: parent
                                text: "×"
                                color: M3Colors.color.on_error_container
                                font.pixelSize: 18
                                font.bold: true
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: data.modelData.dismiss()
                            }
                        }
                    }

                    Timer {
                        interval: data.modelData.expireTimeout > 0 ? data.modelData.expireTimeout : 5000
                        running: !data.modelData.resident && data.modelData.expireTimeout !== 0
                        onTriggered: data.modelData.expire()
                    }
                }
            }
        }
    }

    Rectangle {
        anchors.right: parent.right
        anchors.top: parent.top
        height: notifWindow.cornerSize
        width: notifWindow.cornerSize
        color: "transparent"

        Corner {
            anchors.fill: parent
            color: M3Colors.color.background
            cornerType: "inverted"
            corners: [3]
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        height: notifWindow.cornerSize
        width: notifWindow.cornerSize
        color: "transparent"

        Corner {
            anchors.fill: parent
            color: M3Colors.color.background
            cornerType: "inverted"
            corners: [3]
        }
    }
}
