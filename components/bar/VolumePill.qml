import QtQuick
import Quickshell.Services.Pipewire
import qs.colors
import qs.components
import qs.components.styled

Pill {
  id: root
  // Bind the pipewire node so its volume will be tracked
  PwObjectTracker {
    objects: [Pipewire.defaultAudioSink]
  }
  
  backgroundColor: M3Colors.color.surface_container_high
  leftBubbleColor: M3Colors.color.primary
  
  leftContent: MaterialSymbol {
    anchors.centerIn: parent
    fill: true
    icon: (Pipewire.defaultAudioSink && Pipewire.defaultAudioSink.audio) ? (Pipewire.defaultAudioSink.audio.muted ? "volume_off" : "volume_up") : "volume_off"
    iconColor: M3Colors.color.on_primary
  }

  rightContent: StyledText {
    id: styledText
    anchors.centerIn: parent
    anchors.verticalCenterOffset: 1
    color: M3Colors.color.primary
    text: Pipewire.defaultAudioSink ? Math.floor(Pipewire.defaultAudioSink.audio.volume * 100) : 0
  }

  mouseArea.enabled: true
  mouseArea.acceptedButtons: Qt.LeftButton
  mouseArea.cursorShape: Qt.PointingHandCursor

  mouseArea.onClicked: {
    if (Pipewire.defaultAudioSink && Pipewire.defaultAudioSink.audio) {
      Pipewire.defaultAudioSink.audio.muted = !Pipewire.defaultAudioSink.audio.muted;
    }
  }

  // Scroll to adjust volume
  mouseArea.onWheel: (wheel) => {
    if (Pipewire.defaultAudioSink && Pipewire.defaultAudioSink.audio) {
      var currentVolume = Pipewire.defaultAudioSink.audio.volume;
      var volumeChange = 0.05; // 5% change
      
      if (wheel.angleDelta.y > 0) {
        // Scroll up - increase volume
        Pipewire.defaultAudioSink.audio.volume = Math.min(1.0, currentVolume + volumeChange);
      } else if (wheel.angleDelta.y < 0) {
        // Scroll down - decrease volume
        Pipewire.defaultAudioSink.audio.volume = Math.max(0.0, currentVolume - volumeChange);
      }
    }
  }
}