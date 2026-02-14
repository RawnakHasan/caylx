// TwoColorBox
import QtQuick

import qs.config
import qs.components.styled

Item {
    id: root
    // qmllint disable missing-property

    // ─── Text ─────────────────────────────────────────────────────
    property string primaryText: "Primary Container"
    property string secondaryText: "On Primary Container"

    // ─── Colors ───────────────────────────────────────────────────
    property color mainColor: "#90EE90"
    property color _onMainColor: "#1B4D1B"

    // ─── Geometry ─────────────────────────────────────────────────
    property int radius: 10
    property int boxWidth: 200
    property int boxHeight: 100

    // ─── Text layout ──────────────────────────────────────────────
    property int textMargin: 10

    width: boxWidth
    height: boxHeight

    Column {
        anchors.fill: parent
        spacing: 0

        // ─── Primary container ────────────────────────────────────
        Rectangle {
            width: parent.width
            height: parent.height * 0.5
            color: root.mainColor
            topLeftRadius: root.radius
            topRightRadius: root.radius

            StyledText {
                text: root.primaryText
                font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                color: root._onMainColor
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.margins: root.textMargin
            }
        }

        // ─── Secondary container ──────────────────────────────────
        Rectangle {
            width: parent.width
            height: parent.height * 0.5
            color: root._onMainColor
            bottomLeftRadius: root.radius
            bottomRightRadius: root.radius

            StyledText {
                text: root.secondaryText
                font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                color: root.mainColor
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: root.textMargin
            }
        }
    }
}
