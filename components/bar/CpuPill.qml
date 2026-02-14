import QtQuick

import qs.components
import qs.components.styled
import qs.colors
import qs.services

Pill {
    SystemServices {
        id: sysModules
    }

    backgroundColor: M3Colors.color.surface_container_high
    leftBubbleColor: M3Colors.color.primary

    leftContent: MaterialSymbol {
        anchors.centerIn: parent
        icon: "memory"
        fill: true
        color: M3Colors.color.on_primary
    }

    rightContent: StyledText {
        anchors.centerIn: parent
        text: sysModules.cpuUsage + "%"
        color: M3Colors.color.primary
    }
}
