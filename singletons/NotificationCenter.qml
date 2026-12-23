pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick
import "../types/"

Singleton {
    id: root

    readonly property NotificationServer server: NotificationServer {}
    property list<SavedNotify> savedNotify: []

    readonly property list<SavedNotify> shownNotify: [...root.savedNotify.filter(n => !n.dismissed)].sort((a, b) => a.recieveTime - b.recieveTime)

    Component {
        id: savedNotifyComponent
        SavedNotify {}
    }

    Component {
        id: timers
        Timer {}
    }

    function dismissNotify(id: int): void {
        const notify = root.savedNotify.find(n => n.id == id)
        if (!notify) return;
        notify.setDismissed(true)
    }

    function removeNotify(id: int): void {
        const target = root.savedNotify.findIndex(n => n.id == id)
        const newSaved = [...root.savedNotify]
        newSaved.splice(target, 1)
        root.savedNotify = newSaved
    }

    Connections {
        target: root.server

        function onNotification(notify: Notification) {
            const newNotify = savedNotifyComponent.createObject(root, {
                id: notify.id,
                body: notify.body,
                summary: notify.summary,
                appName: notify.appName,
                dismissed: false,
                recieveTime: (new Date()).getTime()
            });

            if (!newNotify) {
                console.warn(`Failed to create notification`);
                return;
            }

            root.savedNotify = [...root.savedNotify, newNotify];

            const timer = timers.createObject(root, {
                interval: 5000,
                repeat: false,
                running: true,
            })

            timer.triggered.connect(() => {
                root.dismissNotify(newNotify.id)
                timer.destroy()
            })
        }
    }
}
