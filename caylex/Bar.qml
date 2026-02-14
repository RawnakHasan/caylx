import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.colors
import qs.components
import qs.components.bar

PanelWindow {
    id: panel

    // qmllint disable missing-property
    property real barHeight: Appearance.bar.height
    property string barPlacement: Appearance.bar.placement
    property real spacing: Appearance.bar.margin
    property real margin: Appearance.bar.margin
    property real rounding: Appearance.rounding / 2
    property string distro: Appearance.distro
    property bool isTop: barPlacement === "bottom" ? false : true

    implicitHeight: panel.barHeight
    visible: true
    color: "transparent"

    anchors {
        top: isTop
        bottom: !isTop
        right: true
        left: true
    }

    Rectangle {
        id: leftContainer
        anchors.left: parent.left
        height: panel.barHeight
        width: leftLayout.implicitWidth + panel.margin
        color: M3Colors.color.background
        bottomRightRadius: panel.isTop ? panel.rounding : 0
        topRightRadius: panel.isTop ? 0 : panel.rounding

        // Expose property to add content dynamically
        property alias leftItems: leftContent.children

        RowLayout {
            id: leftLayout
            anchors.fill: parent
            anchors.leftMargin: panel.margin
            spacing: panel.spacing

            Row {  // Changed from Item to Row
                id: leftContent
                Layout.alignment: Qt.AlignVCenter
                spacing: panel.spacing  // Add spacing between children

                Distro {
                    distro: panel.distro
                }
                ActiveWindowPill {}
                Workspace {}
            }
        }
    }

    Rectangle {
        id: centerContainer
        anchors.centerIn: parent
        height: panel.barHeight
        width: centerLayout.implicitWidth
        color: M3Colors.color.background
        radius: panel.barHeight

        // Expose these properties to add content dynamically
        property alias leftItems: leftElements.children
        property alias centerItem: centerElement.children
        property alias rightItems: rightElements.children

        RowLayout {
            id: centerLayout
            anchors.centerIn: parent
            spacing: panel.spacing

            // Left side elements
            Item {
                id: leftElements
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: childrenRect.width
                implicitHeight: childrenRect.height
            }

            // Center element (always centered)
            Item {
                id: centerElement
                Layout.alignment: Qt.AlignCenter
                implicitWidth: childrenRect.width
                implicitHeight: childrenRect.height

                // Clock { anchors.verticalCenterOffset: isTop ? -4 : 4 }
                ClockPill {}
            }

            // Right side elements
            Item {
                id: rightElements
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: childrenRect.width
                implicitHeight: childrenRect.height
            }
        }
    }

    Rectangle {
        id: rightContainer
        anchors.right: parent.right
        height: panel.barHeight
        width: rightLayout.implicitWidth + panel.margin
        color: M3Colors.color.background
        bottomLeftRadius: panel.isTop ? panel.rounding : 0
        topLeftRadius: panel.isTop ? 0 : panel.rounding

        // Expose property to add content dynamically
        property alias rightItems: rightContent.children

        RowLayout {
            id: rightLayout
            anchors.fill: parent
            anchors.rightMargin: panel.margin
            spacing: panel.spacing

            Item {
                id: rightContent
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: childrenRect.width
                implicitHeight: childrenRect.height

                Row {
                    spacing: panel.spacing
                    MemoryPill {}
                    CpuPill {}
                    VolumePill {}
                    BrightnessPill {}
                    // BatteryPill { }
                    SettingsButton {}
                    RightSidebarButton {}
                    // PaletteViewerButton { }
                    // ColorPickerButton { }
                }
            }
        }
    }

    // Corners (same as before)
    Rectangle {
        id: rightCornerForLeftContainer
        anchors.left: leftContainer.right
        anchors.leftMargin: -12
        height: panel.barHeight
        width: panel.barHeight
        color: "transparent"
        z: -1
        Corner {
            anchors.fill: parent
            corners: panel.isTop ? [1] : [2]
            cornerType: "cubic"
            cornerHeight: panel.barHeight
            color: M3Colors.color.background
            z: -1
        }
    }

    Rectangle {
        id: leftCornerForCenterContainer
        anchors.right: centerContainer.left
        anchors.rightMargin: -18
        height: panel.barHeight
        width: panel.barHeight
        color: "transparent"
        z: -1
        Corner {
            anchors.fill: parent
            corners: panel.isTop ? [0] : [3]
            cornerType: "cubic"
            cornerHeight: panel.barHeight
            color: M3Colors.color.background
            z: -1
        }
    }

    Rectangle {
        id: rightCornerForCenterContainer
        anchors.left: centerContainer.right
        anchors.leftMargin: -18
        height: panel.barHeight
        width: panel.barHeight
        color: "transparent"
        z: -1
        Corner {
            anchors.fill: parent
            corners: panel.isTop ? [1] : [2]
            cornerType: "cubic"
            cornerHeight: panel.barHeight
            color: M3Colors.color.background
            z: -1
        }
    }

    Rectangle {
        id: leftCornerForRightContainer
        anchors.right: rightContainer.left
        anchors.rightMargin: -12
        height: panel.barHeight
        width: panel.barHeight
        color: "transparent"
        z: -1
        Corner {
            anchors.fill: parent
            corners: panel.isTop ? [0] : [3]
            cornerType: "cubic"
            cornerHeight: panel.barHeight
            color: M3Colors.color.background
            z: -1
        }
    }
}
