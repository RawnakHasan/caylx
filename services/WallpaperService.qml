pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io
import Qt.labs.folderlistmodel

import qs.config

Singleton {
    id: root

    property string wallpaperDir: Directories.walls //"/home/steel/wallpaper"
    property var excludedFolders: ["Arknights/Mobile", "Honkai-Star-Rail/Mobile", "Punishing-Gray-Raven/Mobile", "Vtubers/Mobile", "Wallpapers-Phone", "Wuthering-Waves/Mobile", "Zenless-Zone-Zero/Mobile"]
    property string cacheDir: Directories.cache.toString().replace("file://", "") + "/wallpaper-thumbs"
    property int thumbSize: 256
    property string wallpaperScript: `${Directories.shellScriptsDir}/colors/applyWallpaper.sh`

    property list<string> wallpapers: []
    property var wallpaperMap: ({})
    property var processedFiles: ({})

    property alias folderModel: folderModel
    property alias cacheModel: cacheModel

    property int currentIndex: 0
    property bool isProcessing: false

    Process {
        id: createCacheDir
        command: ["sh", "-c", "mkdir -p '" + root.cacheDir + "' && ls '" + root.cacheDir + "' > /dev/null"]
        running: true
        onExited: exitCode => {
            if (exitCode === 0) {
                cacheModel.folder = "file://" + root.cacheDir;
                folderModel.folder = "file://" + root.wallpaperDir;
            } else {
                console.error("[ServiceWallpaper] Failed to create cache directory:", root.cacheDir);
            }
        }
    }

    FolderListModel {
        id: folderModel
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.webp", "*.bmp", "*.PNG", "*.JPG", "*.JPEG"]
        showDirs: false
        showFiles: true
        showDotAndDotDot: false
        showOnlyReadable: true

        onFolderChanged: {
            console.log("[ServiceWallpaper] Scanning wallpaper folder:", root.wallpaperDir);
        }

        onCountChanged: {
            console.log("[ServiceWallpaper] Found", count, "wallpapers in folder");
            if (count === 0) {
                console.warn("[ServiceWallpaper] No wallpapers found! Check if folder exists:", root.wallpaperDir);
            }
            if (count > 0 && !root.isProcessing) {
                root.generateThumbnails();
            }
        }

        onStatusChanged: {
            if (status === FolderListModel.Ready && count === 0) {
                console.warn("[ServiceWallpaper] Folder is ready but empty. Path:", root.wallpaperDir);
            }
        }
    }

    FolderListModel {
        id: cacheModel
        nameFilters: ["*.jpg"]
        showDirs: false
        showFiles: true
        showDotAndDotDot: false
        showOnlyReadable: true

        onFolderChanged: {
            console.log("[ServiceWallpaper] Cache folder changed to:", folder);
        }

        onCountChanged: {
            console.log("[ServiceWallpaper] Cache contains", count, "thumbnails");
            root.updateWallpapersList();
        }

        onStatusChanged: {
            console.log("[ServiceWallpaper] Cache model status:", status);
        }
    }

    function generateThumbnails() {
        if (folderModel.count === 0 || root.isProcessing)
            return;
        console.log("[ServiceWallpaper] Starting thumbnail generation for", folderModel.count, "wallpapers");
        root.isProcessing = true;
        currentIndex = 0;
        processNextThumbnail();
    }

    function processNextThumbnail() {
        while (currentIndex < folderModel.count) {
            const originalPath = folderModel.get(currentIndex, "filePath");

            let skip = false;
            for (let i = 0; i < root.excludedFolders.length; i++) {
                const folder = root.excludedFolders[i];
                if (originalPath.includes("/" + folder + "/") || originalPath.endsWith("/" + folder)) {
                    skip = true;
                    break;
                }
            }
            if (skip) {
                console.log("[ServiceWallpaper] Skipping excluded wallpaper:", originalPath);
                currentIndex++;
                continue;
            }

            if (!root.processedFiles[originalPath]) {
                const hash = root.hashString(originalPath);
                const thumbPath = root.cacheDir + "/" + hash + ".jpg";

                root.processedFiles[originalPath] = true;

                thumbChecker.originalPath = originalPath;
                thumbChecker.thumbPath = thumbPath;
                thumbChecker.command = ["test", "-f", thumbPath];
                thumbChecker.running = true;
                return;
            }

            currentIndex++;
        }

        // All done
        console.log("[ServiceWallpaper] Thumbnail generation completed. Updating wallpapers list...");
        root.isProcessing = false;
        updateWallpapersList();
    }

    function hashString(str) {
        var hash = 5381;
        for (var i = 0; i < str.length; i++) {
            hash = ((hash << 5) + hash) + str.charCodeAt(i); // hash * 33 + c
        }
        return (hash >>> 0).toString(36); // Convert to base36 string
    }

    Process {
        id: thumbChecker
        property string originalPath: ""
        property string thumbPath: ""

        onExited: exitCode => {
            if (exitCode === 0) {
                console.log("[ServiceWallpaper] Thumbnail exists:", thumbPath);
                root.wallpaperMap[thumbPath] = originalPath;
                root.currentIndex++;
                root.processNextThumbnail();
            } else {
                console.log("[ServiceWallpaper] Generating thumbnail for:", originalPath);
                thumbGenerator.originalPath = originalPath;
                thumbGenerator.thumbPath = thumbPath;
                thumbGenerator.command = ["convert", originalPath, "-resize", root.thumbSize + "x" + root.thumbSize + "^", "-gravity", "center", "-extent", root.thumbSize + "x" + root.thumbSize, "-quality", "85", thumbPath];
                thumbGenerator.running = true;
            }
        }
    }

    Process {
        id: thumbGenerator
        property string originalPath: ""
        property string thumbPath: ""

        onExited: exitCode => {
            if (exitCode === 0) {
                console.log("[ServiceWallpaper] Thumbnail generated successfully:", thumbPath);
                root.wallpaperMap[thumbPath] = originalPath;
            } else {
                console.error("[ServiceWallpaper] Failed to generate thumbnail for:", originalPath);
            }
            root.currentIndex++;
            root.processNextThumbnail();
        }
    }

    function updateWallpapersList() {
        const newWallpapers = [];

        console.log("[ServiceWallpaper] Updating wallpapers list from cache...");
        for (let i = 0; i < cacheModel.count; i++) {
            const cachePath = cacheModel.get(i, "filePath");

            const originalPath = root.getOriginalPath(cachePath);

            let skip = false;
            for (let i = 0; i < root.excludedFolders.length; i++) {
                const folder = root.excludedFolders[i];
                if (originalPath.includes("/" + folder + "/") || originalPath.endsWith("/" + folder)) {
                    skip = true;
                    break;
                }
            }
            if (skip)
                continue;

            if (cachePath && cachePath.length) {
                newWallpapers.push(cachePath);
            }
        }

        console.log("[ServiceWallpaper] Total wallpapers available:", newWallpapers.length);
        root.wallpapers = newWallpapers;
    }

    function getOriginalPath(cachePath: string): string {
        return root.wallpaperMap[cachePath] || cachePath;
    }

    function setWallpaper(cachePath: string) {
        const originalPath = getOriginalPath(cachePath);
        if (originalPath) {
            console.log("[ServiceWallpaper] Setting wallpaper:", originalPath);
            wallpaperSetter.exec([wallpaperScript, originalPath]);
            wallpapersChanged();
        } else {
            console.error("[ServiceWallpaper] Cannot find original path for:", cachePath);
        }
    }

    Process {
        id: wallpaperSetter

        onExited: exitCode => {
            if (exitCode === 0) {
                console.log("[ServiceWallpaper] Wallpaper set successfully");
            } else {
                console.error("[ServiceWallpaper] Failed to set wallpaper. Exit code:", exitCode);
            }
        }
    }

    function refresh() {
        console.log("[ServiceWallpaper] Refreshing wallpaper list");
        const folder = folderModel.folder;
        folderModel.folder = "";
        folderModel.folder = folder;
    }
}
