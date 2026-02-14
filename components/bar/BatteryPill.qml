import QtQuick
import Quickshell.Services.UPower

import qs.colors
import qs.components
import qs.components.styled
import qs.services

Pill {
    id: batteryPill
    visible: Battery.available

    backgroundColor: M3Colors.color.surface_container_high
    leftBubbleColor: {
        if (Battery.isCriticalAndNotCharging)
            return M3Colors.color.error;
        if (Battery.isLowAndNotCharging)
            return M3Colors.color.tertiary;
        if (Battery.isCharging)
            return M3Colors.color.primary_container;
        return M3Colors.color.primary;
    }

    leftContent: MaterialSymbol {
        anchors.centerIn: parent
        fill: Battery.isCharging
        icon: {
            if (Battery.isCharging)
                return "battery_charging_full";
            if (Battery.percentage >= 0.9)
                return "battery_full";
            if (Battery.percentage >= 0.6)
                return "battery_5_bar";
            if (Battery.percentage >= 0.5)
                return "battery_4_bar";
            if (Battery.percentage >= 0.3)
                return "battery_3_bar";
            if (Battery.percentage >= 0.2)
                return "battery_2_bar";
            if (Battery.percentage >= 0.1)
                return "battery_1_bar";
            return "battery_0_bar";
        }
        iconColor: {
            if (Battery.isCriticalAndNotCharging)
                return M3Colors.color.on_error;
            if (Battery.isLowAndNotCharging)
                return M3Colors.color.on_tertiary;
            if (Battery.isCharging)
                return M3Colors.color.on_primary;
            return M3Colors.color.on_secondary;
        }
    }

    rightContent: Item {
        implicitWidth: batteryText.implicitWidth
        implicitHeight: batteryText.implicitHeight

        StyledText {
            id: batteryText
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 1
            color: {
                if (Battery.isCriticalAndNotCharging)
                    return M3Colors.color.error;
                if (Battery.isLowAndNotCharging)
                    return M3Colors.color.tertiary;
                return M3Colors.color.primary;
            }
            text: Math.floor(Battery.percentage * 100)
        }
    }
}
