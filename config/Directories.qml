pragma Singleton

import QtCore
import QtQuick
import Quickshell

import qs.functions

Singleton {
    readonly property string shellName: "caylx-v2"

    // Standard Locations
    readonly property string home: StandardPaths.standardLocations(StandardPaths.HomeLocation)[0]
    readonly property string config: StandardPaths.standardLocations(StandardPaths.ConfigLocation)[0]
    // Reason I don't want to put my files inside ~/.local/state/quickshell/
    //readonly property string shllState: StandardPaths.standardLocations(StandardPaths.StateLocation)[0]
    readonly property string cache: StandardPaths.standardLocations(StandardPaths.CacheLocation)[0]
    readonly property string genericCache: StandardPaths.standardLocations(StandardPaths.GenericCacheLocation)[0]
    readonly property string documents: StandardPaths.standardLocations(StandardPaths.DocumentsLocation)[0]
    readonly property string downloads: StandardPaths.standardLocations(StandardPaths.DownloadLocation)[0]
    readonly property string pictures: StandardPaths.standardLocations(StandardPaths.PicturesLocation)[0]
    readonly property string music: StandardPaths.standardLocations(StandardPaths.MusicLocation)[0]
    readonly property string videos: StandardPaths.standardLocations(StandardPaths.MoviesLocation)[0]

    // Non Standard Locations
    readonly property string shellState: FileUtils.trimFileProtocol(`${Directories.home}/.local/state/${Directories.shellName}`)
    readonly property string shellConfigFile: FileUtils.trimFileProtocol(`${Directories.config}/${Directories.shellName}/config.json`)
    readonly property string materialColorsFile: FileUtils.trimFileProtocol(`${Directories.shellState}/colors.json`)

    readonly property string shellRootDir: FileUtils.trimFileProtocol(`${Directories.config}/quickshell/${Directories.shellName}`)
    readonly property string shellScriptsDir: FileUtils.trimFileProtocol(`${Directories.config}/quickshell/${Directories.shellName}/scripts`)

    // User Locations
    property string walls: FileUtils.trimFileProtocol(`${Directories.pictures}/Wallpaper`)
}