pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick
import "../types/"

Singleton {
	id: root

	readonly property NotificationServer server: NotificationServer {}
	property list<SavedNotify> savedNotify: []
	readonly property list<SavedNotify> shownNotify: root.noPopup ? [] : root.savedNotify.filter(n => !n.dismissed)
	readonly property list<SavedNotify> unreadNotify: root.savedNotify.filter(n => !n.read)
	property bool noPopup: false

	function dismissNotify(id: int): void {
		const notify = root.savedNotify.find(n => n.notifyId == id);
		if (!notify)
			return;
		notify.setDismissed(true);
	}

	function readNotify(id: int): void {
		const notify = root.savedNotify.find(n => n.notifyId == id);
		if (!notify)
			return;
		notify.setRead(true);
	}

	function removeNotify(id: int): void {
		const target = root.savedNotify.findIndex(n => n.notifyId == id);
		const newSaved = [...root.savedNotify];
		newSaved.splice(target, 1);
		root.savedNotify = newSaved;
	}

	function readAllNotify() {
		for (const notify of root.savedNotify) {
			if (!notify.read) {
				notify.setRead(true);
			}
		}
	}

	function removeAllNotify() {
		root.savedNotify = [];
	}

	function toggleNoPopup() {
		root.noPopup = !root.noPopup;
	}

	Component {
		id: savedNotifyComponent

		SavedNotify {}
	}

	Component {
		id: timers

		Timer {}
	}

	Connections {
		function onNotification(notify: Notification) {
			const newNotify = savedNotifyComponent.createObject(root, {
				notifyId: notify.id,
				body: notify.body,
				summary: notify.summary,
				appName: notify.appName,
				dismissed: false,
				read: false
			});

			notify.dismiss();

			if (!newNotify) {
				console.warn(`Failed to create notification`);
				return;
			}

			root.savedNotify = [...root.savedNotify, newNotify];

			const timer = timers.createObject(root, {
				interval: 5000,
				repeat: false,
				running: true
			});

			timer.triggered.connect(() => {
				root.dismissNotify(newNotify.notifyId);
				timer.destroy();
			});
		}

		target: root.server
	}
}
