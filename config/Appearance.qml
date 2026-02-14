pragma Singleton

import Quickshell
import QtQuick

import qs.colors
import qs.config

Singleton {
    id: root
    property string distro: "arch"

    // ─── Universal ─────────────────────────────
    property string fontFamily: "Rubik"
    property int fontSize: 18
    property int iconSize: 20
    property string iconFont: "Material Symbols Rounded"
    property string fontMonospaceFamily: "JetBrainsMono Nerd Font"
    property real rounding: 20

    // ─── Palette Viewer ────────────────────────
    property QtObject paletteViewer: QtObject {
        // ─── General ─────────────────────────────
        // ─── Window Sizing ───────────────────────
        property real minWidthFactor: 3 / 4
        property real minHeightFactor: 3 / 4

        property string windowTitle: "ColorPaletteViewer"
        property real backgroundOpacity: 0.9
        property color colorBg: M3Colors.color.background

        // ─── Modules ─────────────────────────────
        property real swatchesPixelSize: 18
    }

    // ─── Bar ───────────────────────────────────
    property QtObject bar: QtObject {
        id: barObj
        property real height: 40
        property string placement: Config.bar.placement
        property real margin: 5

        // ─── Bar Modules ─────────────────────────

        // ─── Workspace ───────────────────────────
        property QtObject workspace: QtObject {
            // ─── General ───────────────────────────
            property int height: buttonHeight + margin * 2
            property int width: (buttonWidth * count) + (spacing * (count - 1)) + (buttonWidthActive - buttonWidth) + margin * 2
            property int count: Config.workspace.count
            property string format: Config.workspace.format
            // ─── Button sizing ─────────────────────
            property real buttonHeight: barObj.height / 2
            property real buttonWidth: barObj.height / 2
            property real buttonWidthActive: barObj.height * 1.25
            // ─── Radii ─────────────────────────────
            property real buttonRadius: buttonHeight
            property real containerRadius: buttonHeight
            // ─── Spacing ───────────────────────────
            property real spacing: 5
            property real margin: barObj.margin
            // ─── Colors ────────────────────────────
            property color containerBg: M3Colors.color.surface_container_high
            property color activeBtnBg: M3Colors.color.primary
            property color activeBtnText: M3Colors.color.on_primary
            property color inactiveWindowBtnBg: M3Colors.color.secondary_container
            property color inactiveWindowBtnText: M3Colors.color.on_secondary_container
            property color inactiveBtnBg: M3Colors.color.surface_container
            property color inactiveBtnText: M3Colors.color.on_surface
        }

        // ─── Clock ───────────────────────────────
        property QtObject clock: QtObject {
            id: barClockObj
            // property int height: bar.height - bar.margin

            // ─── Colors ───────────────────────────────────────────────────
            readonly property color colorPrimary: M3Colors.color.primary
            readonly property color colorSurfaceText: M3Colors.color.tertiary
            readonly property color colorOutline: M3Colors.color.secondary

            // ─── Font ─────────────────────────────────────────────────────
            property string fontFamily: "Titan One"
            property int fontWeight: 600
            property real fontSize: 32
            property real overlapFontSizeAdd: 10

            // ─── Layout spacing ───────────────────────────────────────────
            property real rowSpacing: -6
            property real colonMargin: 10
            property real colonBottomPadding: 5

            // ─── Mask offsets ─────────────────────────────────────────────
            property real overlapXOffset: colonBottomPadding
            property real overlapXExtraOffset: 3
            property real overlapYOffset: barClockObj.rowSpacing

            // ─── Mask settings ────────────────────────────────────────────
            property real maskThresholdMin: maskSpreadAtMin / 2
            property real maskSpreadAtMin: 1.0
            property bool maskInverted: true
        }

        // ─── Common Buttons ─────────────────────────────────────────────
        property QtObject btn: QtObject {
            property real size: barObj.height - barObj.margin * 2
            property color bg: M3Colors.color.primary
            property color iconColor: M3Colors.color.on_primary
            property real iconSize: 24
        }
    }

    // ─── Wallpaper Switcher ────────────────────
    property QtObject wallpaperSwitcher: QtObject {
        // ─── Window ──────────────────────────────
        property string windowTitle: "WallpaperSelector"
        property real windowWidthDiv: 1.5
        property real windowHeightDiv: 2.5

        // ─── Layout (safe to extract) ────────────
        property int outerMargin: 12
        property int columnSpacing: 12

        // ─── Search bar (safe) ───────────────────
        property int searchBarHeight: 45
        property int searchBarRadius: 45
        property int searchIconWidth: 90
        property int searchIconSize: 24
        property int searchFontSize: 16
        property string searchPlaceholder: "Search wallpapers..."

        // ─── Delegate (safe) ─────────────────────
        property int delegateWidth: 350
        property int delegateHeight: 220
        property int delegateMargin: 10
        property int delegateRadius: 16
        property int delegateBorderWidth: 5

        // ─── Image (safe) ────────────────────────
        property int imageMargin: 3
        property int imageMaskRadius: 13
        property int imageSrcW: 400
        property int imageSrcH: 300

        // ─── Filename label ──────────────────────
        property int filenameFontSize: 12
        property int filenameMargin: 8
    }

    // ─── Launchers ─────────────────────────────
    property QtObject launcher: QtObject {
        property QtObject emoji: QtObject {
            // ─── Limits & thresholds ───────────────────────────────────────
            property int maxVisibleEmojis: 50
            property int fuzzyLimit: 50
            property int fuzzyThreshold: -10000

            // ─── Sizes ─────────────────────────────────────────────────────
            property int itemHeight: 50
            property int itemRadius: 10
            property int emojiBoxSize: itemHeight
            property int emojiFontSize: root.fontSize * 2
            property int descriptionFontSize: root.fontSize
            property int emptyStateHeight: itemHeight * 2
            property int bottomPaddingHeight: 10

            // ─── Spacing & margins ─────────────────────────────────────────
            property int columnSpacing: 5
            property int descriptionContainerMargin: columnSpacing
            property int descriptionLeftMargin: descriptionContainerMargin
            property int descriptionRightMargin: descriptionContainerMargin

            // ─── Borders & animation ──────────────────────────────────────
            property int selectedBorderWidth: 2
            property int animationDuration: 150

            // ─── Text ──────────────────────────────────────────────────────
            property int emptyStateFontSize: root.fontSize * 2
            property string fontFamily: "Apple Color Emoji"
        }
        property QtObject app: QtObject {}
        property QtObject math: QtObject {}
        property QtObject shell: QtObject {
            // ─── Limits & search ───────────────────────────────────────────
            property int fuzzyLimit: 50
            property int fuzzyThreshold: -10000

            // ─── Layout sizing ────────────────────────────────────────────
            property int headerHeight: 60
            property int itemHeight: 50
            property int emptyStateHeight: 60
            property int bottomPaddingHeight: 10

            property int itemRadius: 10
            property int iconRadius: 6

            property int iconBoxSize: 40
            property int arrowWidth: 20

            // ─── Spacing & margins ─────────────────────────────────────────
            property int columnSpacing: 8
            property int headerSpacing: 4
            property int rowSpacing: 15
            property int rowSideMargin: 5
            property int textColumnSpacing: 2

            // ─── Font sizes ────────────────────────────────────────────────
            property string fontMonospaceFamily: root.fontMonospaceFamily
            property int headerIconSize: 24
            property int headerTextSize: root.fontSize
            property int itemTextSize: root.fontSize
            property int commandTextSize: 10
            property int arrowTextSize: root.iconSize

            // ─── Borders & animation ──────────────────────────────────────
            property int selectedBorderWidth: 2
            property int animationDuration: 150

            // ─── Colors ───────────────────────────────────────────────────
            property color headerBg: M3Colors.color.background
            property color itemBg: M3Colors.color.surface_container
            property color itemBgSelected: M3Colors.color.secondary_container
            property color emptyBg: M3Colors.color.background

            property color iconBg: M3Colors.color.secondary
            property color iconColor: M3Colors.color.on_secondary
            property color iconBgSelected: M3Colors.color.primary
            property color iconColorSelected: M3Colors.color.on_primary

            property color borderSelected: M3Colors.color.primary

            property color textPrimary: M3Colors.color.primary
            property color textSecondary: M3Colors.color.secondary
            property color textMuted: M3Colors.color.tertiary
            property color textDim: M3Colors.color.primary_fixed_dim
        }
    }

    // ─── Sidebars ──────────────────────────────
    property QtObject sidebar: QtObject {
        property real height: Screen.height / 1.5
        property real width: 350
        property color bgColor: M3Colors.color.background
        property real cornerSize: 50
        property real margin: 10
        property real spacing: 10
        property real outerRounding: 20
        property real innerRouding: 10
        property real containerHeight: height - cornerSize
        property real containerWidth: width - cornerSize
        property real containerRadius: cornerSize / 2
        property real itemContainerWidth: containerWidth - margin * 2
        property real itemContainerHeight: containerHeight - margin * 2
        property real itemContainerCornerRadius: containerRadius - margin
        property real itemColumn: 3
        property real itemColumnSpacing: margin / 2
        property real itemRatio: 1 / 2
        property real itemWidth: (itemContainerWidth - (itemColumn - 1) * itemColumnSpacing) / itemColumn
        property real itemHeight: itemWidth * itemRatio
        property real inactiveItemCornerRadius: itemContainerCornerRadius
        property real activeItemCornerRadius: itemHeight / 2
        property real itemIconSize: 36
    }
}
