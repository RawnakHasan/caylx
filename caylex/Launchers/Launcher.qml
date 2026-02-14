import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

import qs.colors
import qs.components

PanelWindow {
    id: root
    property real cornerSize: 50
    property real margin: 10
    property color bg: M3Colors.color.background
    property color fg: M3Colors.color.surface_container_high
    property color primary: M3Colors.color.primary
    property color onPrimary: M3Colors.color.on_primary
    property bool revealed: false
    property string searchText: ""

    visible: true
    focusable: true
    anchors.bottom: true
    exclusiveZone: 0
    implicitHeight: Screen.height / 2
    implicitWidth: Screen.width / 3 + root.cornerSize
    color: "transparent"

    mask: Region {
        item: slideContainer
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: root.revealed ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    MouseArea {
        anchors.fill: parent
        enabled: root.revealed
        z: -1  // Behind the slideContainer

        onClicked: {
            root.revealed = false;
            searchInput.text = "";
            searchInput.prefix = "";
        }
    }

    Rectangle {
        id: slideContainer
        z: 0
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: root.revealed ? 0 : -height
        topLeftRadius: root.cornerSize / 2
        topRightRadius: root.cornerSize / 2
        height: Screen.height / 2
        width: Screen.width / 3
        color: root.bg

        ColumnLayout {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: root.margin
            spacing: root.margin

            Rectangle {
                Layout.preferredHeight: slideContainer.height * (5 / 6) - root.margin * 2
                Layout.preferredWidth: slideContainer.width - root.margin * 2
                color: root.fg
                radius: root.cornerSize / 2 - root.margin

                Loader {
                    id: launcher
                    anchors.fill: parent
                    anchors.margins: 10
                    source: `${{
                        ">": "ShellLauncher",
                        ":": "EmojiLauncher",
                        // "=": "MathLauncher",
                        "'": "QRLauncher",
                        ";": "ClipboardLauncher",
                        ",": "ColorPaletteLauncher"
                    }[root.searchText[0]] ?? "AppLauncher"}.qml`

                    Binding {
                        target: launcher.item
                        property: "searchQuery"
                        value: {
                            const firstChar = root.searchText[0];
                            if (firstChar === ">" || firstChar === ":" || firstChar === "=" || firstChar === "'" || firstChar === ";") {
                                return root.searchText.substring(1);
                            }
                            return root.searchText;
                        }
                        when: launcher.item !== null
                    }

                    // Handle copy requests from launchers (like EmojiLauncher)
                    Connections {
                        target: launcher.item

                        function onCopyRequested(text) {
                            Quickshell.clipboardText = text;
                            // console.log("Copied to clipboard:", text)

                            // Close launcher after copying
                            root.revealed = false;
                        }

                        function onExecuteCommand(command) {
                            // console.log("Executing command:", command)

                            // Execute the shell command
                            // const fullCommand = "qs -c caylx-v2 " + command + " toggle"
                            Quickshell.execDetached(["qs", "-c", "caylx-v2", "ipc", "call", command, "toggle"]);

                            // Close launcher after executing
                            root.revealed = false;
                        }

                        function onExecuteApp(app) {
                            app.execute();

                            // Close launcher after executing
                            root.revealed = false;
                        }

                        ignoreUnknownSignals: true
                    }
                }
            }

            Rectangle {
                Layout.preferredHeight: slideContainer.height * (1 / 6) - root.margin
                Layout.preferredWidth: slideContainer.width - root.margin * 2
                color: root.fg
                radius: root.cornerSize / 2 - root.margin

                RowLayout {
                    anchors.fill: parent
                    spacing: 0
                    Rectangle {
                        Layout.preferredHeight: parent.height
                        Layout.preferredWidth: parent.height
                        radius: root.cornerSize / 2 - root.margin
                        color: root.primary

                        MaterialSymbol {
                            icon: `${{
                                ">": "terminal",
                                ":": "emoji_language",
                                // "=": "calculate",
                                "'": "qr_code",
                                ";": "assignment",
                                ",": "palette"
                            }[root.searchText[0]] ?? "search"}`
                            iconColor: M3Colors.color.on_primary
                            anchors.centerIn: parent
                            iconSize: 32
                        }
                    }
                    Rectangle {
                        Layout.preferredHeight: parent.height
                        Layout.preferredWidth: parent.width - parent.height
                        color: root.fg
                        radius: root.cornerSize / 2 - root.margin

                        TextInput {
                            id: searchInput
                            anchors.fill: parent
                            anchors.margins: 15
                            color: M3Colors.color.on_surface
                            font.pixelSize: 14
                            verticalAlignment: Text.AlignVCenter
                            selectByMouse: true
                            focus: root.revealed
                            selectionColor: M3Colors.color.primary
                            selectedTextColor: M3Colors.color.on_primary
                            clip: true

                            property string prefix: ""  // Store the prefix separately

                            onTextChanged: {
                                // Prevent removing the prefix
                                if (prefix !== "" && !text.startsWith(prefix)) {
                                    text = prefix;
                                    cursorPosition = text.length;
                                    return;
                                }
                                root.searchText = text;
                            }

                            // Forward navigation keys to the loaded launcher
                            Keys.onPressed: event => {
                                // Check if launcher has a handleKeyPress function (like EmojiLauncher)
                                // qmllint disable missing-property
                                if (launcher.item && typeof launcher.item.handleKeyPress === 'function') {
                                    const handled = launcher.item.handleKeyPress(event);
                                    if (handled) {
                                        event.accepted = true;
                                    }
                                }
                            // qmllint enable missing-property
                            }

                            Text {
                                visible: searchInput.text.length === 0
                                text: "Search..."
                                color: M3Colors.color.on_surface
                                opacity: 0.5
                                font: searchInput.font
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            Keys.onEscapePressed: {
                                searchInput.text = "";
                                searchInput.prefix = "";
                                root.revealed = false;
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            height: root.cornerSize
            width: root.cornerSize
            anchors.left: parent.right
            anchors.bottom: parent.bottom
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: root.bg
                cornerType: "inverted"
                corners: [2]
            }
        }

        Rectangle {
            height: root.cornerSize
            width: root.cornerSize
            anchors.right: parent.left
            anchors.bottom: parent.bottom
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: root.bg
                cornerType: "inverted"
                corners: [3]
            }
        }

        Behavior on anchors.bottomMargin {
            NumberAnimation {
                duration: 300
                easing.type: Easing.OutCubic
            }
        }
    }

    IpcHandler {
        target: "Launcher"
        function open(): void {
            root.revealed = true;
            searchInput.prefix = "";
            searchInput.text = "";
            searchInput.forceActiveFocus();
            searchInput.cursorPosition = searchInput.text.length;
        }
        function close(): void {
            root.revealed = false;
            searchInput.prefix = "";
            searchInput.text = "";
        }
        function toggle(): void {
            if (root.revealed && searchInput.prefix === "") {
                root.revealed = false;
                searchInput.prefix = "";
                searchInput.text = "";
            } else {
                root.revealed = true;
                searchInput.prefix = "";
                searchInput.text = "";
                searchInput.forceActiveFocus();
                searchInput.cursorPosition = searchInput.text.length;
            }
        }
    }

    IpcHandler {
        target: "ShellLauncher"
        function open(): void {
            root.revealed = true;
            searchInput.prefix = ">";
            searchInput.text = ">";
            searchInput.forceActiveFocus();
            searchInput.cursorPosition = searchInput.text.length;
        }
        function close(): void {
            root.revealed = false;
            searchInput.prefix = "";
            searchInput.text = "";
        }
        function toggle(): void {
            if (root.revealed && searchInput.prefix === ">") {
                root.revealed = false;
                searchInput.prefix = "";
                searchInput.text = "";
            } else {
                root.revealed = true;
                searchInput.prefix = ">";
                searchInput.text = ">";
                searchInput.forceActiveFocus();
                searchInput.cursorPosition = searchInput.text.length;
            }
        }
    }

    IpcHandler {
        target: "EmojiLauncher"
        function open(): void {
            root.revealed = true;
            searchInput.prefix = ":";
            searchInput.text = ":";
            searchInput.forceActiveFocus();
            searchInput.cursorPosition = searchInput.text.length;
        }
        function close(): void {
            root.revealed = false;
            searchInput.prefix = "";
            searchInput.text = "";
        }
        function toggle(): void {
            if (root.revealed && searchInput.prefix === ":") {
                root.revealed = false;
                searchInput.prefix = "";
                searchInput.text = "";
            } else {
                root.revealed = true;
                searchInput.prefix = ":";
                searchInput.text = ":";
                searchInput.forceActiveFocus();
                searchInput.cursorPosition = searchInput.text.length;
            }
        }
    }

    IpcHandler {
        target: "MathLauncher"
        function open(): void {
            root.revealed = true;
            searchInput.prefix = "=";
            searchInput.text = "=";
            searchInput.forceActiveFocus();
            searchInput.cursorPosition = searchInput.text.length;
        }
        function close(): void {
            root.revealed = false;
            searchInput.prefix = "";
            searchInput.text = "";
        }
        function toggle(): void {
            if (root.revealed && searchInput.prefix === "=") {
                root.revealed = false;
                searchInput.prefix = "";
                searchInput.text = "";
            } else {
                root.revealed = true;
                searchInput.prefix = "=";
                searchInput.text = "=";
                searchInput.forceActiveFocus();
                searchInput.cursorPosition = searchInput.text.length;
            }
        }
    }

    IpcHandler {
        target: "ClipboardLauncher"
        function open(): void {
            root.revealed = true;
            searchInput.prefix = ";";
            searchInput.text = ";";
            searchInput.forceActiveFocus();
            searchInput.cursorPosition = searchInput.text.length;
        }
        function close(): void {
            root.revealed = false;
            searchInput.prefix = "";
            searchInput.text = "";
        }
        function toggle(): void {
            if (root.revealed && searchInput.prefix === ";") {
                root.revealed = false;
                searchInput.prefix = "";
                searchInput.text = "";
            } else {
                root.revealed = true;
                searchInput.prefix = ";";
                searchInput.text = ";";
                searchInput.forceActiveFocus();
                searchInput.cursorPosition = searchInput.text.length;
            }
        }
    }
}
