pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root

    readonly property NotificationServer server: NotificationServer {}
    property var savedNotify: []
    property var lastestNotify: null

    onLastestNotifyChanged: {
        if (root.lastestNotify) {
            timer.start();
        }
    }

    Timer {
        id: timer
        interval: 5000
        repeat: false
        running: false

        onTriggered: {
            root.lastestNotify = null;
        }
    }

    Connections {
        target: root.server

        function onNotification(notify: Notification) {
            const newNotify = {
                body: notify.body,
                summary: notify.summary,
                appName: notify.appName
            };

            root.savedNotify = [...root.savedNotify, newNotify];

            root.lastestNotify = newNotify;
        }
    }
}
