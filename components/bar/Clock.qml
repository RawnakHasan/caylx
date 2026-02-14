import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

import qs.config

Item {
    id: root
    anchors.centerIn: parent
    implicitWidth: row.implicitWidth

    // ─── Time ─────────────────────────────────────────────────────
    property int currentHour: new Date().getHours()
    property string currentMinute: Qt.formatTime(new Date(), "mm")

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            var now = new Date();
            root.currentHour = now.getHours();
            root.currentMinute = Qt.formatTime(now, "mm");
        }
    }

    // qmllint disable missing-property
    // ─── Colors ───────────────────────────────────────────────────
    readonly property color colorPrimary: Appearance.bar.clock.colorPrimary // M3Colors.color.primary
    readonly property color colorSurfaceText: Appearance.bar.clock.colorSurfaceText // M3Colors.color.tertiary
    readonly property color colorOutline: Appearance.bar.clock.colorOutline // M3Colors.color.secondary

    // ─── Font ─────────────────────────────────────────────────────
    property string fontFamily: Appearance.bar.clock.fontFamily // "Titan One"
    property int fontWeight: Appearance.bar.clock.fontWeight // 600
    property real fontSize: Appearance.bar.clock.fontSize // 42
    property real overlapFontSizeAdd: Appearance.bar.clock.overlapFontSizeAdd // 10

    // ─── Layout spacing ───────────────────────────────────────────
    property real rowSpacing: Appearance.bar.clock.rowSpacing // -6
    property real colonMargin: Appearance.bar.clock.colonMargin // 10
    property real colonBottomPadding: Appearance.bar.clock.colonBottomPadding // 5

    // ─── Mask offsets ─────────────────────────────────────────────
    property real overlapXOffset: Appearance.bar.clock.overlapXOffset // 5
    property real overlapXExtraOffset: Appearance.bar.clock.overlapXExtraOffset // 3
    property real overlapYOffset: Appearance.bar.clock.overlapYOffset // -6

    // ─── Mask settings ────────────────────────────────────────────
    property real maskThresholdMin: Appearance.bar.clock.maskThresholdMin // 0.5
    property real maskSpreadAtMin: Appearance.bar.clock.maskSpreadAtMin // 1.0
    property bool maskInverted: Appearance.bar.clock.maskInverted // true
    // qmllint enable missing-property

    // ─── Hour digits ──────────────────────────────────────────────
    property string hourDigit1: {
        var h = currentHour > 12 ? currentHour - 12 : currentHour;
        if (h === 0)
            h = 12;
        return Math.floor(h / 10).toString();
    }

    property string hourDigit2: {
        var h = currentHour > 12 ? currentHour - 12 : currentHour;
        if (h === 0)
            h = 12;
        return (h % 10).toString();
    }

    // ─── Minute digits ────────────────────────────────────────────
    property string minuteDigit1: currentMinute[0]
    property string minuteDigit2: currentMinute[1]

    // ─── Layout ───────────────────────────────────────────────────
    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: root.rowSpacing

        // ─── Hour first digit (masked) ────────────────────────────
        Item {
            Layout.preferredWidth: text1.width
            Layout.preferredHeight: text1.height

            Text {
                id: text1
                text: root.hourDigit1
                font.pixelSize: root.fontSize
                font.family: root.fontFamily
                font.weight: root.fontWeight
                color: root.colorSurfaceText
                style: Text.Raised
                styleColor: root.colorOutline
                antialiasing: true
                visible: false
                layer.enabled: true
            }

            Item {
                id: maskItem
                width: parent.width
                height: parent.height
                visible: false
                layer.enabled: true

                Text {
                    text: root.hourDigit2
                    font.pixelSize: root.fontSize + root.overlapFontSizeAdd
                    font.family: root.fontFamily
                    font.weight: root.fontWeight
                    color: "white"
                    style: Text.Raised
                    styleColor: root.colorOutline
                    antialiasing: true
                    x: text1.width - root.overlapXOffset - root.overlapXExtraOffset
                    y: root.overlapYOffset
                }
            }

            MultiEffect {
                source: text1
                anchors.fill: text1
                maskEnabled: true
                maskSource: maskItem
                maskInverted: root.maskInverted
                maskThresholdMin: root.maskThresholdMin
                maskSpreadAtMin: root.maskSpreadAtMin
            }
        }

        // ─── Hour second digit ────────────────────────────────────
        Text {
            text: root.hourDigit2
            font.pixelSize: root.fontSize
            font.family: root.fontFamily
            font.weight: root.fontWeight
            color: root.colorPrimary
            style: Text.Raised
            styleColor: root.colorOutline
            antialiasing: true
        }

        // ─── Colon ────────────────────────────────────────────────
        Text {
            text: ":"
            font.pixelSize: root.fontSize
            font.family: root.fontFamily
            font.weight: root.fontWeight
            color: root.colorPrimary
            style: Text.Raised
            styleColor: root.colorOutline
            antialiasing: true
            bottomPadding: root.colonBottomPadding
            Layout.leftMargin: root.colonMargin
            Layout.rightMargin: root.colonMargin
        }

        // ─── Minute first digit (masked) ──────────────────────────
        Item {
            Layout.preferredWidth: text2.width
            Layout.preferredHeight: text2.height

            Text {
                id: text2
                text: root.minuteDigit1
                font.pixelSize: root.fontSize
                font.family: root.fontFamily
                font.weight: root.fontWeight
                color: root.colorSurfaceText
                style: Text.Raised
                styleColor: root.colorOutline
                antialiasing: true
                visible: false
                layer.enabled: true
                renderType: Text.NativeRendering
            }

            Item {
                id: maskItem2
                width: parent.width
                height: parent.height
                visible: false
                layer.enabled: true

                Text {
                    text: root.minuteDigit2
                    font.pixelSize: root.fontSize + root.overlapFontSizeAdd
                    font.family: root.fontFamily
                    font.weight: root.fontWeight
                    color: "white"
                    style: Text.Raised
                    styleColor: root.colorOutline
                    antialiasing: true
                    x: text2.width - root.overlapXOffset - root.overlapXExtraOffset
                    y: root.overlapYOffset
                }
            }

            MultiEffect {
                source: text2
                anchors.fill: text2
                maskEnabled: true
                maskSource: maskItem2
                maskInverted: root.maskInverted
                maskThresholdMin: root.maskThresholdMin
                maskSpreadAtMin: root.maskSpreadAtMin
            }
        }

        // ─── Minute second digit ──────────────────────────────────
        Text {
            text: root.minuteDigit2
            font.pixelSize: root.fontSize
            font.family: root.fontFamily
            font.weight: root.fontWeight
            color: root.colorPrimary
            style: Text.Raised
            styleColor: root.colorOutline
            antialiasing: true
        }
    }
}
