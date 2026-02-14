pragma ComponentBehavior: Bound

import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: root

    // ─── Number formats ────────────────────────────────────────────
    property list<string> japaneseNumbers: [
    "一", "二", "三", "四", "五",
    "六", "七", "八", "九", "十",
    "十一", "十二", "十三", "十四", "十五",
    "十六", "十七", "十八", "十九", "二十"
    ]

    property list<string> englishNumbers: [
        "1", "2", "3", "4", "5",
        "6", "7", "8", "9", "10",
        "11", "12", "13", "14", "15",
        "16", "17", "18", "19", "20"
    ]

    property list<string> arabicNumbers: [
        "١", "٢", "٣", "٤", "٥",
        "٦", "٧", "٨", "٩", "١٠",
        "١١", "١٢", "١٣", "١٤", "١٥",
        "١٦", "١٧", "١٨", "١٩", "٢٠"
    ]

    property list<string> thaiNumbers: [
        "๑", "๒", "๓", "๔", "๕",
        "๖", "๗", "๘", "๙", "๑๐",
        "๑๑", "๑๒", "๑๓", "๑๔", "๑๕",
        "๑๖", "๑๗", "๑๘", "๑๙", "๒๐"
    ]

    property list<string> bengaliNumbers: [
        "১", "২", "৩", "৪", "৫",
        "৬", "৭", "৮", "৯", "১০",
        "১১", "১২", "১৩", "১৪", "১৫",
        "১৬", "১৭", "১৮", "১৯", "২০"
    ]

    property list<string> persianNumbers: [
        "۱", "۲", "۳", "۴", "۵",
        "۶", "۷", "۸", "۹", "۱۰",
        "۱۱", "۱۲", "۱۳", "۱۴", "۱۵",
        "۱۶", "۱۷", "۱۸", "۱۹", "۲۰"
    ]

    property list<string> chineseSimplifiedNumbers: [
        "一", "二", "三", "四", "五",
        "六", "七", "八", "九", "十",
        "十一", "十二", "十三", "十四", "十五",
        "十六", "十七", "十八", "十九", "二十"
    ]

    property list<string> koreanNumbers: [
        "일", "이", "삼", "사", "오",
        "육", "칠", "팔", "구", "십",
        "십일", "십이", "십삼", "십사", "십오",
        "십육", "십칠", "십팔", "십구", "이십"
    ]

    // qmllint disable missing-property
    property string format: Appearance.bar.workspace.format

    function getNumber(index) {
        if (format === "japanese") return japaneseNumbers[index]
        if (format === "english") return englishNumbers[index]
        if (format === "arabic") return arabicNumbers[index]
        if (format === "thai") return thaiNumbers[index]
        if (format === "bengali") return bengaliNumbers[index]
        if (format === "persian") return persianNumbers[index]
        if (format === "chinese") return chineseSimplifiedNumbers[index]
        if (format === "korean") return koreanNumbers[index]
        if (format === "minimal") return []
        return []
    }

    // ─── Layout + sizing (formerly hardcoded) ──────────────────────
    property int workspaceCount: Appearance.bar.workspace.count

    property real buttonHeight: Appearance.bar.workspace.buttonHeight
    property real buttonWidth: Appearance.bar.workspace.buttonWidth
    property real buttonWidthActive: Appearance.bar.workspace.buttonWidthActive

    property real buttonRadius: buttonHeight
    property real containerRadius: buttonHeight

    property real spacing: Appearance.bar.workspace.spacing
    property real margin: Appearance.bar.workspace.margin

    property real pressedScale: 0.9
    property real activeTextScale: 1.05

    // ─── Animations ────────────────────────────────────────────────
    property int widthAnimDuration: 200
    property int colorAnimDuration: 200
    property int scaleAnimDuration: 100

    // ─── Colors ────────────────────────────────────────────────────
    property color containerBg: Appearance.bar.workspace.containerBg
    property color activeBtnBg: Appearance.bar.workspace.activeBtnBg
    property color activeBtnText: Appearance.bar.workspace.activeBtnText
    property color inactiveWindowBtnBg: Appearance.bar.workspace.inactiveWindowBtnBg
    property color inactiveWindowBtnText: Appearance.bar.workspace.inactiveWindowBtnText
    property color inactiveBtnBg: Appearance.bar.workspace.inactiveBtnBg
    property color inactiveBtnText: Appearance.bar.workspace.inactiveBtnText

    // ─── Container layout ──────────────────────────────────────────
    implicitHeight: Appearance.bar.workspace.height
    implicitWidth: Appearance.bar.workspace.width
    // qmllint enable missing-property

    color: containerBg
    radius: containerRadius


    // ─── Workspaces row ────────────────────────────────────────────
    RowLayout {
        anchors.centerIn: parent
        anchors.leftMargin: root.margin
        anchors.rightMargin: root.margin
        spacing: root.spacing

        Repeater {
            model: root.workspaceCount

            Rectangle {
                id: wsButton
                required property int index

                // ─── Workspace state ───────────────────────────────
                property int wsId: index + 1
                property var ws: Hyprland.workspaces.values.find(w => w.id === wsId)
                property bool isActive: Hyprland.focusedWorkspace?.id === wsId

                // ─── Geometry ──────────────────────────────────────
                implicitWidth: isActive ? root.buttonWidthActive : root.buttonWidth
                implicitHeight: root.buttonHeight
                radius: root.buttonRadius
                color: isActive ? root.activeBtnBg : (ws ? root.inactiveWindowBtnBg : root.inactiveBtnBg)
                scale: mouseArea.pressed ? root.pressedScale : 1.0

                // ─── Animations ────────────────────────────────────
                Behavior on implicitWidth {
                    NumberAnimation {
                        duration: root.widthAnimDuration
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on color {
                    ColorAnimation {
                        duration: root.colorAnimDuration
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on scale {
                    NumberAnimation {
                        duration: root.scaleAnimDuration
                        easing.type: Easing.OutCubic
                    }
                }

                // ─── Label ─────────────────────────────────────────
                Text {
                    anchors.centerIn: parent
                    text: root.getNumber(wsButton.index)
                    font.bold: true
                    color: wsButton.isActive ? root.activeBtnText : (wsButton.ws ? root.inactiveWindowBtnText : root.inactiveBtnText )
                    scale: wsButton.isActive ? root.activeTextScale : 1.0

                    Behavior on color {
                        ColorAnimation {
                            duration: root.colorAnimDuration
                            easing.type: Easing.OutCubic
                        }
                    }

                    Behavior on scale {
                        NumberAnimation {
                            duration: root.widthAnimDuration
                            easing.type: Easing.OutCubic
                        }
                    }
                }

                // ─── Mouse Input ───────────────────────────────────
                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch("workspace " + wsButton.wsId)
                }
            }
        }
    }
}
