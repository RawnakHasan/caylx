import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

import qs.colors

FloatingWindow {
  id: root
  title: "Caylx Settings"

  property int margin: 10

  color: "transparent"
  minimumSize: "1000x600"
  visible: false

  property real pageTabHeight: (600 - root.margin * 2) / 10 - 10

  Rectangle {
    anchors.centerIn: parent
    height: parent.height
    width: parent.width
    color: M3Colors.color.background

    Rectangle {
      anchors.centerIn: parent
      height: parent.height - root.margin * 2
      width: parent.width - root.margin * 2
      color: M3Colors.color.background
      radius: 10

      Rectangle {
        id: panelContainer
        anchors.left: parent.left
        height: parent.height
        width: parent.width / 5
        color: M3Colors.color.surface_container
        radius: 10

        ColumnLayout {
          anchors.top: parent.top
          spacing: 10

          Repeater {
            model: 10
            Rectangle {
              height: 48
              width: panelContainer.width
            }
          }
        }
      }

      Rectangle {
        anchors.right: parent.right
        height: parent.height
        width: parent.width - parent.width / 5 - root.margin
        color: M3Colors.color.surface_container
        radius: 10
      }
    }
  }

  // ─── IPC ───────────────────────────────────────────────────────
  IpcHandler {
    target: "Settings"

    function open(): void   { root.visible = true }
    function close(): void  { root.visible = false }
    function toggle(): void { root.visible = !root.visible }
  }
}