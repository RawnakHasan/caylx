pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../scripts/FuzzySort.js" as FuzzySort

import qs.config
import qs.components
import qs.components.styled

Rectangle {
    id: shellLauncher

    // ─── State ─────────────────────────────────────────────────────
    property string searchQuery: ""
    property int selectedIndex: 0
    color: "transparent"

    signal executeCommand(string command)

    // qmllint disable missing-property
    // ─── Limits & search ───────────────────────────────────────────
    property int fuzzyLimit: Appearance.launcher.shell.fuzzyLimit
    property int fuzzyThreshold: Appearance.launcher.shell.fuzzyThreshold

    // ─── Layout sizing ────────────────────────────────────────────
    property int headerHeight: Appearance.launcher.shell.headerHeight
    property int itemHeight: Appearance.launcher.shell.itemHeight
    property int emptyStateHeight: Appearance.launcher.shell.emptyStateHeight
    property int bottomPaddingHeight: Appearance.launcher.shell.bottomPaddingHeight

    property int itemRadius: Appearance.launcher.shell.itemRadius
    property int iconRadius: Appearance.launcher.shell.iconRadius

    property int iconBoxSize: Appearance.launcher.shell.iconBoxSize
    property int arrowWidth: Appearance.launcher.shell.arrowWidth

    // ─── Spacing & margins ─────────────────────────────────────────
    property int columnSpacing: Appearance.launcher.shell.columnSpacing
    property int headerSpacing: Appearance.launcher.shell.headerSpacing
    property int rowSpacing: Appearance.launcher.shell.rowSpacing
    property int rowSideMargin: Appearance.launcher.shell.rowSideMargin
    property int textColumnSpacing: Appearance.launcher.shell.textColumnSpacing

    // ─── Font sizes ────────────────────────────────────────────────
    property string fontMonospaceFamily: Appearance.launcher.shell.fontMonospaceFamily
    property int headerIconSize: Appearance.launcher.shell.headerIconSize
    property int headerTextSize: Appearance.launcher.shell.headerTextSize
    property int itemTextSize: Appearance.launcher.shell.itemTextSize
    property int commandTextSize: Appearance.launcher.shell.commandTextSize
    property int arrowTextSize: Appearance.launcher.shell.arrowTextSize

    // ─── Borders & animation ──────────────────────────────────────
    property int selectedBorderWidth: Appearance.launcher.shell.selectedBorderWidth
    property int animationDuration: Appearance.launcher.shell.animationDuration

    // ─── Colors ───────────────────────────────────────────────────
    property color headerBg: Appearance.launcher.shell.headerBg
    property color itemBg: Appearance.launcher.shell.itemBg
    property color itemBgSelected: Appearance.launcher.shell.itemBgSelected
    property color emptyBg: Appearance.launcher.shell.emptyBg

    property color iconBg: Appearance.launcher.shell.iconBg
    property color iconColor: Appearance.launcher.shell.iconColor
    property color iconBgSelected: Appearance.launcher.shell.iconBgSelected
    property color iconColorSelected: Appearance.launcher.shell.iconColorSelected

    property color borderSelected: Appearance.launcher.shell.borderSelected

    property color textPrimary: Appearance.launcher.shell.textPrimary
    property color textSecondary: Appearance.launcher.shell.textSecondary
    property color textMuted: Appearance.launcher.shell.textMuted
    property color textDim: Appearance.launcher.shell.textDim
    // qmllint enable missing-property

    // ─── Command list ─────────────────────────────────────────────
    readonly property var commandList: [
        {
            iconName: "wallpaper",
            displayName: "Wallpaper Switcher",
            command: "WallpaperSelector"
        },
        {
            iconName: "settings",
            displayName: "Settings",
            command: "Settings"
        },
        {
            iconName: "emoji_language",
            displayName: "Emoji Picker",
            command: "EmojiLauncher"
        },
        {
            iconName: "right_panel_close",
            displayName: "Left Sidebar",
            command: "LeftSidebar"
        },
        {
            iconName: "left_panel_close",
            displayName: "Right Sidebar",
            command: "RightSidebar"
        },
        {
            iconName: "earthquake",
            displayName: "Visualizer",
            command: "Visualizer"
        },
        {
            iconName: "palette",
            displayName: "Color Palette",
            command: "ColorPaletteViewer"
        }
    ]

    // ─── Filtered commands ─────────────────────────────────────────
    readonly property var displayedCommands: {
        if (!commandList || commandList.length === 0)
            return [];

        if (searchQuery && searchQuery.trim().length > 0) {
            const results = FuzzySort.go(searchQuery.trim(), commandList, {
                key: "displayName",
                limit: fuzzyLimit,
                threshold: fuzzyThreshold
            });

            return results.map(result => ({
                        iconName: result.obj.iconName,
                        displayName: result.obj.displayName,
                        command: result.obj.command,
                        highlightedName: result.highlight("<b>", "</b>"),
                        isSearchResult: true
                    }));
        }

        return commandList.map(item => ({
                    iconName: item.iconName,
                    displayName: item.displayName,
                    command: item.command,
                    highlightedName: item.displayName,
                    isSearchResult: false
                }));
    }

    onDisplayedCommandsChanged: {
        selectedIndex = 0;
        if (displayedCommands.length > 0)
            ensureVisible(0);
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

    function handleKeyPress(event) {
        if (displayedCommands.length === 0)
            return false;

        if (event.key === Qt.Key_Down) {
            selectedIndex = Math.min(selectedIndex + 1, displayedCommands.length - 1);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Up) {
            selectedIndex = Math.max(selectedIndex - 1, 0);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            const cmd = displayedCommands[selectedIndex].command;
            executeCommand(cmd);
            // console.log("Executing command:", cmd)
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
            spacing: shellLauncher.columnSpacing

            // ─── Header ──────────────────────────────────────────────
            // Rectangle {
            //     Layout.fillWidth: true
            //     Layout.preferredHeight: shellLauncher.headerHeight
            //     radius: shellLauncher.itemRadius
            //     color: shellLauncher.headerBg
            //     visible: shellLauncher.searchQuery.trim().length === 0

            //     ColumnLayout {
            //         anchors.centerIn: parent
            //         spacing: shellLauncher.headerSpacing

            //         MaterialSymbol {
            //             Layout.alignment: Qt.AlignHCenter
            //             icon: "electric_bolt"
            //             fill: true
            //             font.pixelSize: shellLauncher.headerIconSize
            //         }

            //         StyledText {
            //             text: "Shell Commands"
            //             color: shellLauncher.textPrimary
            //             font.pixelSize: shellLauncher.headerTextSize
            //             font.bold: true
            //         }
            //     }
            // }

            // ─── Empty state ─────────────────────────────────────────
            Rectangle {
                visible: shellLauncher.displayedCommands.length === 0 && shellLauncher.searchQuery.trim().length > 0
                Layout.fillWidth: true
                Layout.preferredHeight: shellLauncher.emptyStateHeight
                radius: shellLauncher.itemRadius
                color: shellLauncher.emptyBg

                StyledText {
                    anchors.centerIn: parent
                    text: "No commands found for \"" + shellLauncher.searchQuery + "\""
                    color: shellLauncher.textMuted
                    font.pixelSize: shellLauncher.headerTextSize
                }
            }

            // ─── Command list ────────────────────────────────────────────
            Repeater {
                id: repeater
                model: shellLauncher.displayedCommands.length

                delegate: Rectangle {
                    id: commandItem
                    required property int index  // Add required property

                    Layout.fillWidth: true
                    Layout.preferredHeight: shellLauncher.itemHeight
                    radius: shellLauncher.itemRadius

                    color: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.itemBgSelected : shellLauncher.itemBg
                    border.color: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.borderSelected : "transparent"
                    border.width: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.selectedBorderWidth : 0

                    Behavior on color {
                        ColorAnimation {
                            duration: shellLauncher.animationDuration
                        }
                    }
                    Behavior on border.color {
                        ColorAnimation {
                            duration: shellLauncher.animationDuration
                        }
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: shellLauncher.rowSideMargin
                        anchors.rightMargin: shellLauncher.rowSideMargin
                        spacing: shellLauncher.rowSpacing

                        Rectangle {
                            Layout.preferredWidth: shellLauncher.iconBoxSize
                            Layout.preferredHeight: shellLauncher.iconBoxSize
                            radius: shellLauncher.iconRadius
                            color: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.iconBgSelected : shellLauncher.iconBg

                            Behavior on color {
                                ColorAnimation {
                                    duration: shellLauncher.animationDuration
                                }
                            }

                            MaterialSymbol {
                                anchors.centerIn: parent
                                icon: shellLauncher.displayedCommands[commandItem.index].iconName
                                fill: true
                                iconColor: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.iconColorSelected : shellLauncher.iconColor
                                font.pixelSize: shellLauncher.headerIconSize
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            spacing: shellLauncher.textColumnSpacing

                            StyledText {
                                Layout.fillWidth: true
                                text: shellLauncher.displayedCommands[commandItem.index].highlightedName
                                color: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.textPrimary : shellLauncher.textSecondary
                                font.pixelSize: shellLauncher.itemTextSize
                                elide: Text.ElideRight
                                textFormat: shellLauncher.displayedCommands[commandItem.index].isSearchResult ? Text.RichText : Text.PlainText
                            }

                            StyledText {
                                Layout.fillWidth: true
                                text: "qs -c caylx-v2 " + shellLauncher.displayedCommands[commandItem.index].command + " toggle"
                                color: commandItem.index === shellLauncher.selectedIndex ? shellLauncher.textMuted : shellLauncher.textDim
                                font.pixelSize: shellLauncher.commandTextSize
                                font.family: shellLauncher.fontMonospaceFamily
                                elide: Text.ElideRight
                            }
                        }

                        MaterialSymbol {
                            Layout.preferredWidth: shellLauncher.arrowWidth
                            icon: commandItem.index === shellLauncher.selectedIndex ? "arrow_forward_ios" : ""
                            color: shellLauncher.borderSelected
                            font.pixelSize: shellLauncher.arrowTextSize
                            font.bold: true
                            horizontalAlignment: Text.AlignRight
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        hoverEnabled: true
                        onEntered: {
                            shellLauncher.selectedIndex = commandItem.index;
                        }
                        onClicked: {
                            shellLauncher.selectedIndex = commandItem.index;
                            shellLauncher.executeCommand(shellLauncher.displayedCommands[commandItem.index].command);
                        }
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: shellLauncher.bottomPaddingHeight
            }
        }
    }
}
