import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick

import qs.components.visualizer

ShellRoot {
    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel
    property bool isFullscreen: Hyprland.focusedWorkspace.hasFullscreen
    
    readonly property bool isTerminal: {
        if (!activeWindow) return false
        const title = activeWindow.title.toLowerCase()
        const appClass = activeWindow.appId.toLowerCase()
        return title.includes("kitty") || title.includes("alacritty") || appClass.includes("kitty") || appClass.includes("alacritty")
    }
    
    readonly property bool shouldShowVisualizer: !isFullscreen || isTerminal

    LazyLoader {
        id: visualizerLoader
        loading: false
        active: shouldShowVisualizer
        
        VisualizerComponent {}
    }

    IpcHandler {
        target: "Visualizer"

        function enable(): void { visualizerLoader.active = true }
        function disable(): void { visualizerLoader.active = false }
        function toggle(): void { visualizerLoader.active = !visualizerLoader.active }
    }
}