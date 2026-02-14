// FourColorBox
import QtQuick

import qs.config
import qs.components.styled

Item {
    id: root
    // qmllint disable missing-property

    // ─── Text ─────────────────────────────────────────────────────
    property string topLeftText: "Template Text"
    property string topRightText: "Template Text"
    property string middleText: "Template Text"
    property string bottomText: "Template Text"

    // ─── Colors ───────────────────────────────────────────────────
    property color fixedColor: "#fff"
    property color fixedDimColor: "#fff"
    property color _onFixedColor: "#fff"
    property color _onFixedVariantColor: "#fff"

    // ─── Geometry ─────────────────────────────────────────────────
    property int radius: 10
    property int boxWidth: 200
    property int boxHeight: 150

    // ─── Text layout ──────────────────────────────────────────────
    property int textMargin: 8
    property int textHorizontalPadding: 16

    width: boxWidth
    height: boxHeight

    Column {
        anchors.fill: parent
        spacing: 0

        // ─── Top row ──────────────────────────────────────────────
        Row {
            width: parent.width
            height: parent.height * 0.4
            spacing: 0

            Rectangle {
                width: parent.width * 0.5
                height: parent.height
                color: root.fixedColor
                topLeftRadius: root.radius

                StyledText {
                    text: root.topLeftText
                    font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                    color: root._onFixedColor
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.margins: root.textMargin
                    width: parent.width - root.textHorizontalPadding
                    wrapMode: Text.WordWrap
                }
            }

            Rectangle {
                width: parent.width * 0.5
                height: parent.height
                color: root.fixedDimColor
                topRightRadius: root.radius

                StyledText {
                    text: root.topRightText
                    font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                    color: root._onFixedColor
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.margins: root.textMargin
                    width: parent.width - root.textHorizontalPadding
                    wrapMode: Text.WordWrap
                }
            }
        }

        // ─── Middle box ───────────────────────────────────────────
        Rectangle {
            width: parent.width
            height: parent.height * 0.3
            color: root._onFixedColor

            StyledText {
                text: root.middleText
                font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                color: root.fixedColor
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: root.textMargin
            }
        }

        // ─── Bottom box ───────────────────────────────────────────
        Rectangle {
            width: parent.width
            height: parent.height * 0.3
            color: root._onFixedVariantColor
            bottomLeftRadius: root.radius
            bottomRightRadius: root.radius

            StyledText {
                text: root.bottomText
                font.pixelSize: Appearance.paletteViewer.swatchesPixelSize
                color: root.fixedColor
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: root.textMargin
            }
        }
    }
}
