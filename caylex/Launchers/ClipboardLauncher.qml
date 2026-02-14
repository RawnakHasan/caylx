import QtQuick
import Quickshell.Io
import QtQuick.Controls
import QtQuick.Layouts
import qs.colors

Rectangle {
    id: clipboardLauncher
    property string searchQuery: ""
    property var cliphistLines: []
    property var filteredLines: []
    property int selectedIndex: 0

    signal copyRequested(string text)

    Process {
        id: cliphist
        running: true
        command: ["cliphist", "list"]

        stdout: StdioCollector {
            onStreamFinished: {
                // Split output into lines, remove line numbers, and filter out empty ones
                clipboardLauncher.cliphistLines = this.text.split('\n').filter(line => line.trim() !== '').map(line => {
                    // Remove the line number prefix (number followed by tab)
                    const tabIndex = line.indexOf('\t');
                    return tabIndex !== -1 ? line.substring(tabIndex + 1) : line;
                });
                console.log("Loaded lines:", clipboardLauncher.cliphistLines.length);
                updateFilteredLines();
            }
        }
    }

    onSearchQueryChanged: {
        updateFilteredLines();
    }

    function updateFilteredLines() {
        if (searchQuery === "") {
            filteredLines = cliphistLines;
        } else {
            filteredLines = cliphistLines.filter(line => line.toLowerCase().includes(searchQuery.toLowerCase()));
        }
        selectedIndex = 0;
        if (filteredLines.length > 0) {
            ensureVisible(0);
        }
    }

    function ensureVisible(index) {
        if (index < 0 || index >= repeater.count)
            return;
        const item = repeater.itemAt(index);
        if (!item)
            return;
        const itemY = item.y;
        const itemHeight = item.height;
        const viewportY = scrollView.ScrollBar.vertical.position * columnLayout.height;
        const viewportHeight = scrollView.height;

        if (itemY + itemHeight > viewportY + viewportHeight) {
            scrollView.ScrollBar.vertical.position = (itemY + itemHeight - viewportHeight) / columnLayout.height;
        } else if (itemY < viewportY) {
            scrollView.ScrollBar.vertical.position = itemY / columnLayout.height;
        }
    }

    anchors.fill: parent
    color: "transparent"

    function handleKeyPress(event) {
        if (filteredLines.length === 0)
            return false;

        if (event.key === Qt.Key_Down) {
            selectedIndex = Math.min(selectedIndex + 1, filteredLines.length - 1);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Up) {
            selectedIndex = Math.max(selectedIndex - 1, 0);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            const selectedText = filteredLines[selectedIndex];
            copyRequested(selectedText);
            console.log("Copying text:", selectedText);
            return true;
        }

        return false;
    }

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true

        ColumnLayout {
            id: columnLayout
            width: scrollView.availableWidth
            spacing: 5

            Rectangle {
                visible: filteredLines.length === 0 && searchQuery.trim().length > 0
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                color: M3Colors.color.surface_container_high
                radius: 5

                Text {
                    anchors.centerIn: parent
                    text: "No clipboard items found for \"" + searchQuery + "\""
                    color: M3Colors.color.on_surface
                    font.pixelSize: 14
                }
            }

            Repeater {
                id: repeater
                model: filteredLines.length

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: itemText.height + 20
                    color: index === selectedIndex ? M3Colors.color.primary_container : M3Colors.color.surface_container_highest
                    radius: 5

                    border.color: index === selectedIndex ? M3Colors.color.on_primary_container : "transparent"
                    border.width: index === selectedIndex ? 2 : 0

                    Behavior on color {
                        ColorAnimation {
                            duration: 150
                        }
                    }

                    Behavior on border.color {
                        ColorAnimation {
                            duration: 150
                        }
                    }

                    Text {
                        id: itemText
                        anchors.centerIn: parent
                        width: parent.width - 20
                        text: filteredLines[index]
                        color: index === selectedIndex ? M3Colors.color.on_primary_container : M3Colors.color.on_surface
                        wrapMode: Text.Wrap
                        elide: Text.ElideRight
                        maximumLineCount: 3

                        Behavior on color {
                            ColorAnimation {
                                duration: 150
                            }
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        hoverEnabled: true
                        onEntered: {
                            selectedIndex = index;
                        }
                        onClicked: {
                            selectedIndex = index;
                            const selectedText = filteredLines[index];
                            copyRequested(selectedText);
                        }
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 10
            }
        }
    }
}
