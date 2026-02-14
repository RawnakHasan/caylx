import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.colors

ScrollView {
    id: root
    anchors.fill: parent
    anchors.margins: 20

    ColumnLayout {
        spacing: 10
        width: root.availableWidth

        // ───────────────── Row 1–3 ─────────────────
        GridLayout {
            columns: 4
            rowSpacing: 10
            columnSpacing: 10
            Layout.fillWidth: true

            // Row 1
            TwoColorBox {
                primaryText: "Primary"
                secondaryText: "On Primary"
                mainColor: M3Colors.color.primary
                _onMainColor: M3Colors.color.on_primary
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Secondary"
                secondaryText: "On Secondary"
                mainColor: M3Colors.color.secondary
                _onMainColor: M3Colors.color.on_secondary
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Tertiary"
                secondaryText: "On Tertiary"
                mainColor: M3Colors.color.tertiary
                _onMainColor: M3Colors.color.on_tertiary
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Error"
                secondaryText: "On Error"
                mainColor: M3Colors.color.error
                _onMainColor: M3Colors.color.on_error
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            // Row 2
            TwoColorBox {
                primaryText: "Primary Container"
                secondaryText: "On Primary Container"
                mainColor: M3Colors.color.primary_container
                _onMainColor: M3Colors.color.on_primary_container
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Secondary Container"
                secondaryText: "On Secondary Container"
                mainColor: M3Colors.color.secondary_container
                _onMainColor: M3Colors.color.on_secondary_container
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Tertiary Container"
                secondaryText: "On Tertiary Container"
                mainColor: M3Colors.color.tertiary_container
                _onMainColor: M3Colors.color.on_tertiary_container
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            TwoColorBox {
                primaryText: "Error Container"
                secondaryText: "On Error Container"
                mainColor: M3Colors.color.error_container
                _onMainColor: M3Colors.color.on_error_container
                Layout.fillWidth: true
                Layout.preferredHeight: 100
            }

            // Row 3
            FourColorBox {
                topLeftText: "Primary Fixed"
                topRightText: "Primary Fixed Dim"
                middleText: "On Primary Fixed"
                bottomText: "On Primary Fixed Variant"
                fixedColor: M3Colors.color.primary_fixed
                fixedDimColor: M3Colors.color.primary_fixed_dim
                _onFixedColor: M3Colors.color.on_primary_fixed
                _onFixedVariantColor: M3Colors.color.on_primary_fixed_variant
                Layout.fillWidth: true
                Layout.preferredHeight: 150
            }

            FourColorBox {
                topLeftText: "Secondary Fixed"
                topRightText: "Secondary Fixed Dim"
                middleText: "On Secondary Fixed"
                bottomText: "On Secondary Fixed Variant"
                fixedColor: M3Colors.color.secondary_fixed
                fixedDimColor: M3Colors.color.secondary_fixed_dim
                _onFixedColor: M3Colors.color.on_secondary_fixed
                _onFixedVariantColor: M3Colors.color.on_secondary_fixed_variant
                Layout.fillWidth: true
                Layout.preferredHeight: 150
            }

            FourColorBox {
                topLeftText: "Tertiary Fixed"
                topRightText: "Tertiary Fixed Dim"
                middleText: "On Tertiary Fixed"
                bottomText: "On Tertiary Fixed Variant"
                fixedColor: M3Colors.color.tertiary_fixed
                fixedDimColor: M3Colors.color.tertiary_fixed_dim
                _onFixedColor: M3Colors.color.on_tertiary_fixed
                _onFixedVariantColor: M3Colors.color.on_tertiary_fixed_variant
                Layout.fillWidth: true
                Layout.preferredHeight: 150
            }

            Item {
                Layout.fillWidth: true
            }
        }

        // ───────────────── Row 4 ─────────────────
        GridLayout {
            columns: 2
            columnSpacing: 10
            rowSpacing: 10
            Layout.fillWidth: true

            RowLayout {
                spacing: 0
                Layout.fillWidth: true

                SingleColorBox {
                    text: "Surface Dim"
                    backgroundColor: M3Colors.color.surface_dim
                    textColor: M3Colors.color.on_surface
                    topLeftRadius: 10
                    bottomLeftRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "Surface"
                    backgroundColor: M3Colors.color.surface
                    textColor: M3Colors.color.on_surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "Surface Bright"
                    backgroundColor: M3Colors.color.surface_bright
                    textColor: M3Colors.color.on_surface
                    topRightRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }
            }

            ColumnLayout {
                spacing: 0
                Layout.fillWidth: true

                SingleColorBox {
                    text: "Inverse Surface"
                    backgroundColor: M3Colors.color.inverse_surface
                    textColor: M3Colors.color.inverse_on_surface
                    topLeftRadius: 10
                    topRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 25
                }

                SingleColorBox {
                    text: "Inverse On Surface"
                    backgroundColor: M3Colors.color.inverse_on_surface
                    textColor: M3Colors.color.inverse_surface
                    bottomLeftRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 25
                }
            }
        }

        // ───────────────── Row 5 ─────────────────
        GridLayout {
            columns: 2
            columnSpacing: 10
            rowSpacing: 10
            Layout.fillWidth: true

            RowLayout {
                spacing: 0
                Layout.fillWidth: true

                SingleColorBox {
                    text: "Surface Container Lowest"
                    backgroundColor: M3Colors.color.surface_container_lowest
                    textColor: M3Colors.color.on_surface
                    topLeftRadius: 10
                    bottomLeftRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 75
                }

                SingleColorBox {
                    text: "Surface Container Low"
                    backgroundColor: M3Colors.color.surface_container_low
                    textColor: M3Colors.color.on_surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 75
                }

                SingleColorBox {
                    text: "Surface Container"
                    backgroundColor: M3Colors.color.surface_container
                    textColor: M3Colors.color.on_surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 75
                }

                SingleColorBox {
                    text: "Surface Container High"
                    backgroundColor: M3Colors.color.surface_container_high
                    textColor: M3Colors.color.on_surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 75
                }

                SingleColorBox {
                    text: "Surface Container Highest"
                    backgroundColor: M3Colors.color.surface_container_highest
                    textColor: M3Colors.color.on_surface
                    topRightRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 75
                }
            }

            SingleColorBox {
                text: "Inverse Primary"
                backgroundColor: M3Colors.color.inverse_primary
                textColor: M3Colors.color.on_surface
                topLeftRadius: 10
                topRightRadius: 10
                bottomLeftRadius: 10
                bottomRightRadius: 10
                Layout.fillWidth: true
                Layout.preferredHeight: 75
            }
        }

        // ───────────────── Row 6 ─────────────────
        GridLayout {
            columns: 3
            columnSpacing: 10
            Layout.fillWidth: true

            RowLayout {
                spacing: 0
                Layout.fillWidth: true

                SingleColorBox {
                    text: "On Surface"
                    backgroundColor: M3Colors.color.on_surface
                    textColor: M3Colors.color.surface
                    topLeftRadius: 10
                    bottomLeftRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "On Surface Variant"
                    backgroundColor: M3Colors.color.on_surface_variant
                    textColor: M3Colors.color.surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "Outline"
                    backgroundColor: M3Colors.color.outline
                    textColor: M3Colors.color.on_surface
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "Outline Variant"
                    backgroundColor: M3Colors.color.outline_variant
                    textColor: M3Colors.color.on_surface
                    topRightRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }
            }

            RowLayout {
                spacing: 10
                Layout.fillWidth: true

                SingleColorBox {
                    text: "Scrim"
                    backgroundColor: M3Colors.color.scrim
                    textColor: M3Colors.color.on_surface
                    topLeftRadius: 10
                    topRightRadius: 10
                    bottomLeftRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }

                SingleColorBox {
                    text: "Shadow"
                    backgroundColor: M3Colors.color.shadow
                    textColor: M3Colors.color.on_surface
                    topLeftRadius: 10
                    topRightRadius: 10
                    bottomLeftRadius: 10
                    bottomRightRadius: 10
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                }
            }
        }
    }
}
