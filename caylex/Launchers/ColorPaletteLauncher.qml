pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    anchors.fill: parent
    property string searchQuery: ""
    color: "transparent"

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true

        ColumnLayout {
            id: columnLayout
            width: scrollView.availableWidth
            spacing: 5

            Repeater {
                id: repeater
                model: 20

                delegate: Rectangle {
                    id: delegateItem
                    required property int index  // Add required property

                    height: 50
                    width: scrollView.availableWidth
                    color: "white"

                    RowLayout {
                        id: rowLayout
                        anchors.fill: parent
                        spacing: 5

                        Rectangle {
                            implicitHeight: parent.height
                            implicitWidth: parent.height
                            color: "blue"
                        }

                        Rectangle {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            color: "pink"

                            Text {
                                anchors.centerIn: parent
                                text: delegateItem.index + 1  // Qualify with delegateItem id
                            }
                        }
                    }
                }
            }
        }
    }
}
