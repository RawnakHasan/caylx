import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Io

import "../../scripts/FuzzySort.js" as FuzzySort

import qs.config
import qs.colors
import qs.components.styled

Rectangle {
    id: emojiLauncher

    // ─── State ─────────────────────────────────────────────────────
    property string searchQuery: ""
    property int selectedIndex: 0
    color: "transparent"

    signal copyRequested(string emoji)

    // ─── Limits & thresholds ───────────────────────────────────────
    property int maxVisibleEmojis: Appearance.launcher.emoji.maxVisibleEmojis
    property int fuzzyLimit: Appearance.launcher.emoji.fuzzyLimit
    property int fuzzyThreshold: Appearance.launcher.emoji.fuzzyThreshold

    // ─── Sizes ─────────────────────────────────────────────────────
    property int itemHeight: Appearance.launcher.emoji.itemHeight
    property int itemRadius: Appearance.launcher.emoji.itemRadius
    property int emojiBoxSize: Appearance.launcher.emoji.emojiBoxSize
    property int emojiFontSize: Appearance.launcher.emoji.emojiFontSize
    property int descriptionFontSize: Appearance.launcher.emoji.descriptionFontSize
    property int emptyStateHeight: Appearance.launcher.emoji.emptyStateHeight
    property int bottomPaddingHeight: Appearance.launcher.emoji.bottomPaddingHeight

    // ─── Spacing & margins ─────────────────────────────────────────
    property int columnSpacing: Appearance.launcher.emoji.columnSpacing
    property int descriptionLeftMargin: Appearance.launcher.emoji.descriptionLeftMargin
    property int descriptionRightMargin: Appearance.launcher.emoji.descriptionRightMargin
    property int descriptionContainerMargin: Appearance.launcher.emoji.descriptionContainerMargin

    // ─── Borders & animation ──────────────────────────────────────
    property int selectedBorderWidth: Appearance.launcher.emoji.selectedBorderWidth
    property int animationDuration: Appearance.launcher.emoji.animationDuration

    // ─── Text ──────────────────────────────────────────────────────
    property int emptyStateFontSize: Appearance.launcher.emoji.emptyStateFontSize
    property string fontFamily: Appearance.launcher.emoji.fontFamily

    FileView {
        id: emojiFile
        path: `${Directories.shellScriptsDir}/emojiData.txt`
        blockLoading: true
    }

    readonly property var emojiData: {
        if (!emojiFile.text())
            return [];
        return emojiFile.text().split("\n").filter(e => e.trim()).map(e => {
            const emoji = e.split(" ")[0];
            const description = e.slice(emoji.length).trim();
            return {
                emoji: emoji,
                description: description
            };
        });
    }

    readonly property var displayedEmojis: {
        if (!emojiData || emojiData.length === 0)
            return [];

        if (searchQuery && searchQuery.trim().length > 0) {
            const results = FuzzySort.go(searchQuery.trim(), emojiData, {
                key: "description",
                limit: fuzzyLimit,
                threshold: fuzzyThreshold
            });

            return results.map(result => ({
                        emoji: result.obj.emoji,
                        description: result.obj.description,
                        highlightedDescription: result.highlight("<b>", "</b>"),
                        isSearchResult: true
                    }));
        }

        return emojiData.slice(0, maxVisibleEmojis).map(item => ({
                    emoji: item.emoji,
                    description: item.description,
                    highlightedDescription: item.description,
                    isSearchResult: false
                }));
    }

    onDisplayedEmojisChanged: {
        selectedIndex = 0;
        if (displayedEmojis.length > 0)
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
        if (displayedEmojis.length === 0)
            return false;

        if (event.key === Qt.Key_Down) {
            selectedIndex = Math.min(selectedIndex + 1, displayedEmojis.length - 1);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Up) {
            selectedIndex = Math.max(selectedIndex - 1, 0);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            const selectedEmoji = displayedEmojis[selectedIndex].emoji;
            copyRequested(selectedEmoji);
            console.log("Copying emoji:", selectedEmoji);
            return true;
        }

        return false;
    }

    Component.onCompleted: {
        console.log("Total emojis loaded:", emojiData.length);
    }

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true

        ColumnLayout {
            id: columnLayout
            width: scrollView.availableWidth
            spacing: columnSpacing

            Rectangle {
                visible: displayedEmojis.length === 0 && searchQuery.trim().length > 0
                Layout.fillWidth: true
                Layout.preferredHeight: emojiLauncher.emptyStateHeight
                color: M3Colors.color.surface_container_high
                radius: itemRadius

                StyledText {
                    anchors.centerIn: parent
                    text: "No emojis found for \"" + searchQuery + "\""
                    color: M3Colors.color.on_surface
                    font.pixelSize: emptyStateFontSize
                }
            }

            Repeater {
                id: repeater
                model: displayedEmojis.length

                Rectangle {
                    height: itemHeight
                    Layout.fillWidth: true
                    radius: itemRadius

                    color: index === selectedIndex ? M3Colors.color.primary : M3Colors.color.surface_container_highest

                    border.color: index === selectedIndex ? M3Colors.color.on_primary : "transparent"

                    border.width: index === selectedIndex ? selectedBorderWidth : 0

                    Behavior on color {
                        ColorAnimation {
                            duration: animationDuration
                        }
                    }

                    Behavior on border.color {
                        ColorAnimation {
                            duration: animationDuration
                        }
                    }

                    RowLayout {
                        anchors.fill: parent
                        spacing: 0

                        Rectangle {
                            Layout.preferredWidth: emojiBoxSize
                            Layout.preferredHeight: emojiBoxSize
                            color: "transparent"

                            StyledText {
                                anchors.centerIn: parent
                                font.pixelSize: emojiFontSize
                                text: displayedEmojis[index].emoji
                                font.family: fontFamily
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.leftMargin: descriptionContainerMargin
                            color: "transparent"

                            StyledText {
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.leftMargin: descriptionLeftMargin
                                anchors.rightMargin: descriptionRightMargin

                                font.pixelSize: descriptionFontSize
                                color: index === selectedIndex ? M3Colors.color.on_primary : M3Colors.color.on_surface

                                elide: StyledText.ElideRight
                                textFormat: displayedEmojis[index].isSearchResult ? StyledText.RichText : StyledText.PlainText

                                text: displayedEmojis[index].highlightedDescription

                                Behavior on color {
                                    ColorAnimation {
                                        duration: animationDuration
                                    }
                                }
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
                            const selectedEmoji = displayedEmojis[index].emoji;
                            copyRequested(selectedEmoji);
                        }
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: emojiLauncher.bottomPaddingHeight
            }
        }
    }
}
