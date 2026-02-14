pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import Quickshell

import qs.colors
import qs.components.styled

Rectangle {
    id: appLauncher
    property string searchQuery: ""
    color: "transparent"

    signal executeApp(DesktopEntry app)

    property real itemSize: 103.8
    property real margin: 5
    property real spacing: margin
    property real rounding: 10
    property real appIconSize: 64
    property real fontSize: 12
    property color bg: M3Colors.color.surface_container_highest
    property color selectedBg: M3Colors.color.primary
    property color iconNameColor: M3Colors.color.on_primary_container
    property color selectedIconNameColor: M3Colors.color.on_primary

    property int selectedIndex: 0
    readonly property var displayedApps: {
        if (!DesktopEntries.applications || !DesktopEntries.applications.values)
            return [];

        if (searchQuery && searchQuery.trim().length > 0) {
            const query = searchQuery.trim().toLowerCase();
            return DesktopEntries.applications.values.filter(app => app.name.toLowerCase().indexOf(query) !== -1);
        }

        return DesktopEntries.applications.values;
    }

    function handleKeyPress(event) {
        if (displayedApps.length === 0)
            return false;

        if (event.key === Qt.Key_Down) {
            selectedIndex = Math.min(selectedIndex + 1, displayedApps.length - 1);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Up) {
            selectedIndex = Math.max(selectedIndex - 1, 0);
            ensureVisible(selectedIndex);
            return true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            const app = displayedApps[selectedIndex];
            if (app) {
                executeApp(app); // Launch the app
            }
            return true;
        }
        return false;
    }

    function ensureVisible(index) {
        const columns = Math.floor(grid.width / grid.cellWidth);
        if (columns <= 0)
            return;
        const row = Math.floor(index / columns);
        const firstIndexInRow = row * columns;

        grid.positionViewAtIndex(firstIndexInRow, GridView.Beginning);
    }

    ScrollView {
        anchors.fill: parent
        clip: true

        GridView {
            id: grid
            anchors.fill: parent
            cellWidth: appLauncher.itemSize
            cellHeight: appLauncher.itemSize
            model: appLauncher.displayedApps

            delegate: Item {
                id: item
                required property int index
                required property var modelData
                width: grid.cellWidth
                height: grid.cellHeight

                Rectangle {
                    anchors.fill: parent
                    anchors.margins: appLauncher.margin
                    color: item.index === appLauncher.selectedIndex ? appLauncher.selectedBg : appLauncher.bg
                    radius: appLauncher.rounding

                    Column {
                        anchors.centerIn: parent
                        spacing: appLauncher.spacing

                        Image {
                            source: Quickshell.iconPath(item.modelData.icon)
                            width: appLauncher.appIconSize
                            height: appLauncher.appIconSize
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        StyledText {
                            text: item.modelData.name
                            color: item.index === appLauncher.selectedIndex ? appLauncher.selectedIconNameColor : appLauncher.iconNameColor
                            font.pixelSize: appLauncher.fontSize
                            horizontalAlignment: Text.AlignHCenter
                            width: parent.width
                            wrapMode: Text.NoWrap
                            elide: Text.ElideRight
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            appLauncher.selectedIndex = item.index;
                            appLauncher.executeApp(item.modelData);
                        }
                        onEntered: {
                            appLauncher.selectedIndex = item.index;
                        }
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }
        }
    }
}
