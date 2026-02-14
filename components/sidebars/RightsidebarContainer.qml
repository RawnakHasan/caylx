import QtQuick
import QtQuick.Layouts

import qs.config
import "rightsidebar"

Rectangle {
    id: root
    color: "transparent"
    // qmllint disable missing-property
    property real itemColumn: Appearance.sidebar.itemColumn
    property real itemColumnSpacing: Appearance.sidebar.itemColumnSpacing
    // qmllint enable missing-property

    GridLayout {
        columns: root.itemColumn
        columnSpacing: root.itemColumnSpacing
        Caffeine {}
        SongRecognize {}
    }
}
