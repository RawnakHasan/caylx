pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

import qs.components
import qs.components.styled
import qs.colors

Pill {
    id: clockPill
    property string timeText: ""
    property string dateText: ""
    property bool isVisible: false

    backgroundColor: M3Colors.color.surface_container_high
    leftBubbleColor: M3Colors.color.primary

    leftContent: StyledText {
        anchors.centerIn: parent
        text: clockPill.timeText
        color: M3Colors.color.on_primary
    }
    rightContent: StyledText {
        anchors.centerIn: parent
        text: clockPill.dateText
        color: M3Colors.color.primary
    }

    LazyLoader {
        id: clockPopupLoader
        loading: true
        ClockPopup {
            visible: clockPill.isVisible
        }
    }

    mouseArea.enabled: true
    mouseArea.acceptedButtons: Qt.LeftButton
    mouseArea.cursorShape: Qt.PointingHandCursor
    mouseArea.onClicked: {
        clockPill.isVisible = !clockPill.isVisible;
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            const now = new Date();
            clockPill.timeText = Qt.formatDateTime(now, "hh:mm A");
            clockPill.dateText = Qt.formatDateTime(now, "ddd, dd/MM");
        }
    }

    Component.onCompleted: {
        const now = new Date();
        clockPill.timeText = Qt.formatDateTime(now, "hh:mm A");
        clockPill.dateText = Qt.formatDateTime(now, "ddd, dd/MM");
    }
}
