import QtQuick
import QtQuick.Controls
import Quickshell

import qs.components
import qs.colors
import qs.config

Rectangle {
    id: qrLauncher
    property string shellDir: Directories.shellScriptsDir
    property string searchQuery: ""
    anchors.fill: parent
    color: "transparent"

    signal copyRequested(string data)

    property bool qrHovered: false  // Add this property to track hover state

    Button {
        id: qrCodeScanner
        anchors.top: parent.top
        anchors.right: parent.right
        hoverEnabled: true

        contentItem: MaterialSymbol {
            icon: "qr_code_scanner"
            fill: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            iconSize: 24
            iconColor: qrCodeScanner.down ? M3Colors.color.on_primary : qrCodeScanner.hovered ? M3Colors.color.on_secondary : M3Colors.color.on_primary_container

            Behavior on iconColor {
                ColorAnimation {
                    duration: 200
                    easing.type: Easing.OutCubic
                }
            }

            scale: qrCodeScanner.down ? 0.95 : 1.0

            Behavior on scale {
                NumberAnimation {
                    duration: 100
                    easing.type: Easing.OutCubic
                }
            }
        }

        background: Rectangle {
            id: bg
            implicitHeight: 50
            implicitWidth: 50
            radius: 10

            color: qrCodeScanner.down ? M3Colors.color.primary : qrCodeScanner.hovered ? M3Colors.color.secondary : M3Colors.color.primary_container

            Behavior on color {
                ColorAnimation {
                    duration: 200
                    easing.type: Easing.OutCubic
                }
            }

            Rectangle {
                id: ripple
                anchors.centerIn: parent
                width: 0
                height: 0
                radius: width / 2
                color: M3Colors.color.primary
                opacity: 0

                states: State {
                    name: "pressed"
                    when: qrCodeScanner.down
                    PropertyChanges {
                        ripple.width: bg.width * 1.5
                        ripple.height: bg.height * 1.5
                        ripple.opacity: 0.2
                    }
                }

                transitions: Transition {
                    to: "pressed"
                    ParallelAnimation {
                        NumberAnimation {
                            target: ripple
                            properties: "width,height"
                            duration: 300
                            easing.type: Easing.OutCubic
                        }
                        NumberAnimation {
                            target: ripple
                            property: "opacity"
                            duration: 300
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }

        onClicked: {
            qrLauncher.copyRequested("QR Code");
            Quickshell.execDetached(["sh", "-c", `${qrLauncher.shellDir}/qrCodeScanner.sh`]);
        }
    }

    QRGenerator {
        id: qrObj
        content: qrLauncher.searchQuery
        join: true
        color: qrLauncher.qrHovered ? M3Colors.color.on_primary : M3Colors.color.primary  // Change color on hover
        background: "transparent"

        // Add smooth color transition
        Behavior on color {
            ColorAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }
    }

    Image {
        id: qrcode
        anchors.centerIn: parent
        source: (qrObj.svgString === "") ? "" : ("data:image/svg+xml;utf8," + qrObj.svgString)
        cache: false

        // Add scale animation on hover
        scale: qrLauncher.qrHovered ? 1.05 : 1.0

        Behavior on scale {
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }
    }

    function copyQRCode() {
        if (qrObj.svgString === "") {
            console.error("No QR code generated");
            return;
        }

        var tempPath = "/tmp/qrcode_" + Date.now() + ".svg";

        // Write SVG string to file
        var writeCommand = "echo '" + qrObj.svgString.replace(/'/g, "'\\''") + "' > '" + tempPath + "'";
        Quickshell.execDetached(["sh", "-c", writeCommand]);

        // Small delay to ensure file is written, then copy and cleanup
        Qt.callLater(function () {
            var copyCommand = "wl-copy < '" + tempPath + "' -t image/svg+xml && sleep 0.1 && rm '" + tempPath + "'";
            Quickshell.execDetached(["sh", "-c", copyCommand]);

            // Emit signal to close the launcher
            copyRequested("QR Code");
            console.log("QR code (SVG) copied for:", searchQuery);
        });
    }

    function handleKeyPress(event) {
        if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            if (searchQuery.trim().length > 0) {
                qrLauncher.copyQRCode();
                return true;
            }
        }
        return false;
    }

    MouseArea {
        anchors.fill: qrcode
        cursorShape: Qt.PointingHandCursor
        hoverEnabled: true  // Enable hover detection

        onEntered: {
            qrLauncher.qrHovered = true;
        }

        onExited: {
            qrLauncher.qrHovered = false;
        }

        onClicked: {
            if (qrLauncher.searchQuery.trim().length > 0) {
                qrLauncher.copyQRCode();
            }
        }
    }
}
