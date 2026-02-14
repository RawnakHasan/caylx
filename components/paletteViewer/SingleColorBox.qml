// SingleColorBox
import QtQuick

import qs.config
import qs.components.styled

Item {
    id: root
    // qmllint disable missing-property

    // ─── Text ─────────────────────────────────────────────────────
    property string text: "Color"

    // ─── Colors ───────────────────────────────────────────────────
    property color backgroundColor: "#808080"
    property color textColor: "#FFFFFF"

    // ─── Geometry ─────────────────────────────────────────────────
    property int boxWidth: 200
    property int boxHeight: 60

    property int topLeftRadius: 0
    property int topRightRadius: 0
    property int bottomLeftRadius: 0
    property int bottomRightRadius: 0

    // ─── Text layout ──────────────────────────────────────────────
    property int fontSize: Appearance.paletteViewer.swatchesPixelSize
    property int textMargin: 10
    property int textHorizontalPadding: 20

    width: boxWidth
    height: boxHeight

    Rectangle {
        anchors.fill: parent
        color: root.backgroundColor
        topLeftRadius: root.topLeftRadius
        topRightRadius: root.topRightRadius
        bottomLeftRadius: root.bottomLeftRadius
        bottomRightRadius: root.bottomRightRadius

        StyledText {
            text: root.text
            font.pixelSize: root.fontSize
            color: root.textColor
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: root.textMargin
            width: parent.width - root.textHorizontalPadding
            wrapMode: Text.WordWrap
        }
    }
}
