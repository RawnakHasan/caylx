import QtQuick
import QtQuick.Window
import QtQuick.Controls

import qs.components

Window {
    id: root

    visible: true

    QRGenerator {
        id: qrObj
        content: txtField.text
        join: true
    }

    TextField {
        id: txtField
        width: parent.width
    }

    Image {
        anchors.top: txtField.bottom
        source: (qrObj.svgString === "") 
                    ? ""
                    : ("data:image/svg+xml;utf8," + qrObj.svgString)
    }
}
