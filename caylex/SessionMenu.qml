pragma ComponentBehavior: Bound
import QtQuick.Layouts
import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

import qs.components
import qs.colors

PanelWindow {
    id: root
    implicitHeight: 310
    implicitWidth: 470
    color: "transparent"
    visible: false
    focusable: true

    WlrLayershell.layer: WlrLayer.Overlay

    GridLayout {
        anchors.fill: parent
        anchors.horizontalCenter: parent.horizontalCenter
        columns: 3
        rows: 2
        columnSpacing: 10
        rowSpacing: 10

        Repeater {
            model: ["power_settings_new", "logout", "lock", "bedtime", "restart_alt", "vital_signs"]

            Rectangle {
                id: dataIndex
                property bool hover: false
                required property var modelData
                required property int index
                height: 150
                width: 150
                color: hover ? M3Colors.color.primary : M3Colors.color.secondary
                radius: hover ? 75 : 20

                Behavior on radius {
                    NumberAnimation {
                        duration: 200
                    }
                }

                Behavior on color {
                    ColorAnimation {
                        duration: 200
                    }
                }

                MaterialSymbol {
                    anchors.centerIn: parent
                    iconColor: parent.hover ? M3Colors.color.on_primary : M3Colors.color.on_secondary
                    icon: parent.modelData
                    fill: parent.hover
                    iconSize: 48
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: parent.hover = true
                    onExited: parent.hover = false
                    onClicked: {
                        // Then execute action
                        switch (parent.modelData) {
                        case "power_settings_new":
                            shutdownProcess.running = true;
                            break;
                        case "logout":
                            logoutProcess.running = true;
                            break;
                        case "lock":
                            lockProcess.running = true;
                            break;
                        case "bedtime":
                            sleepProcess.running = true;
                            break;
                        case "restart_alt":
                            rebootProcess.running = true;
                            break;
                        case "vital_signs":
                            hibernateProcess.running = true;
                            break;
                        }
                        root.visible = false;
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        switch (dataIndex.modelData) {
                        case "power_settings_new":
                            shutdownProcess.running = true;
                            break;
                        case "logout":
                            logoutProcess.running = true;
                            break;
                        case "lock":
                            lockProcess.running = true;
                            break;
                        case "bedtime":
                            sleepProcess.running = true;
                            break;
                        case "restart_alt":
                            rebootProcess.running = true;
                            break;
                        case "vital_signs":
                            hibernateProcess.running = true;
                            break;
                        }
                        root.visible = false;
                    }
                    if (event.key === Qt.Key_Left) {
                        decrementCurrentIndex();
                    }
                    if (event.key === Qt.Key_Right) {
                        incrementCurrentIndex();
                    }
                }
                Keys.onEscapePressed: root.visible = false
            }
        }
    }

    // Process definitions
    Process {
        id: shutdownProcess
        command: ["systemctl", "poweroff"]
        running: false
    }

    Process {
        id: logoutProcess
        command: ["hyprctl", "dispatch", "exit"]
        running: false
    }

    Process {
        id: lockProcess
        command: ["hyprlock"]
        running: false
    }

    Process {
        id: sleepProcess
        command: ["systemctl", "suspend"]
        running: false
    }

    Process {
        id: rebootProcess
        command: ["systemctl", "reboot"]
        running: false
    }

    Process {
        id: hibernateProcess
        command: ["systemctl", "hibernate"]
        running: false
    }

    IpcHandler {
        target: "SessionMenu"
        function open(): void {
            root.visible = true;
        }
        function close(): void {
            root.visible = false;
        }
        function toggle(): void {
            root.visible = !root.visible;
        }
    }
}
