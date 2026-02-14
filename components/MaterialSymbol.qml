import QtQuick

import qs.config
import qs.colors

Text {
    id: materialSymbol

    property string icon: "\ueb8b"
    property color iconColor: M3Colors.color.primary
    property real iconSize: Appearance.iconSize
    property bool fill: false

    text: icon
    font.family: Appearance.iconFont
    color: materialSymbol.iconColor
    font.pixelSize: materialSymbol.iconSize
    renderType: Text.NativeRendering
    font.hintingPreference: Font.PreferNoHinting
    font.variableAxes: {
        "FILL": materialSymbol.fill ? 1 : 0,
        "opsz": materialSymbol.iconSize
    }
}
