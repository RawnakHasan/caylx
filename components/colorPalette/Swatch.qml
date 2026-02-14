import QtQuick
import QtQuick.Layouts

RowLayout {
    id: swatch
    property color color: "blue"
    property string name: "pink"
    spacing: 5

    Rectangle {
        implicitHeight: parent.height
        implicitWidth: parent.height
        color: swatch.color
    }

    Rectangle {
        Layout.fillHeight: true
        Layout.fillWidth: true
        color: "white"
        Text {
            anchors.centerIn: parent
            text: swatch.name
        }
    }
}
