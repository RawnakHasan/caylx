pragma Singleton
import QtQuick
import Quickshell.Services.Notifications

QtObject {
    id: root

    // The notification server singleton
    property NotificationServer server: NotificationServer {
        id: notifServer

        // Advertise capabilities
        bodyHyperlinksSupported: true
        bodyMarkupSupported: true
        bodyImagesSupported: true
        bodySupported: true
        keepOnReload: true
        actionIconsSupported: true
        extraHints: []
        inlineReplySupported: false
        persistenceSupported: false
        imageSupported: true
        actionsSupported: true

        // When notification arrives, mark it as tracked
        onNotification: notification => {
            console.log("Received:", notification.summary);
            notification.tracked = true;  // This keeps it in trackedNotifications
        }
    }

    // Access to tracked notifications
    property alias notifications: notifServer.trackedNotifications

    // Helper functions
    function dismissAll() {
        const notifs = notifServer.trackedNotifications.values;
        for (let i = notifs.length - 1; i >= 0; i--) {
            notifs[i].dismiss();
        }
    }
}
