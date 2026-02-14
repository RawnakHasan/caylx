pragma Singleton

import Quickshell
import Quickshell.Io
import qs.config

Singleton {
    id: shellConfig
    
    // Expose properties at the singleton level
    property alias colorScheme: jsonAdapter.colorScheme
    property alias mode: jsonAdapter.mode
    property alias harmony: jsonAdapter.harmony
    property alias bar: jsonAdapter.bar
    property alias workspace: jsonAdapter.workspace
    
    FileView {
        id: config
        path: Directories.shellConfigFile
        watchChanges: true
        onFileChanged: reload()
        
        JsonAdapter {
            id: jsonAdapter
            property string colorScheme: ""
            property string mode: ""
            property real harmony: 0.0
            property Bar bar: Bar {}
            property Workspace workspace: Workspace {}
        }
    }
    
    component Bar: JsonObject {
        property string placement: "top"
    }
    
    component Workspace: JsonObject {
        property string format: "english"
        property real count: 10
    }
}