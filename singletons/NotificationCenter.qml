pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick
import "../types/"
import "../Constants.js" as Const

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
		const newSaved = [];
		for (const notify of root.savedNotify) {
			if (notify.notifyId == id) {
				notify.destroy();
			} else {
				newSaved.push(notify);
			}
		}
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
		for (const notify of root.savedNotify) {
			notify.destroy();
		}
		root.savedNotify = [];
	}

	function toggleNoPopup() {
		root.noPopup = !root.noPopup;
	}

	onSavedNotifyChanged: {
		if (root.savedNotify.length > Const.Notification.maxNotifyCount) {
			for (let i = 0; i < root.savedNotify.length - Const.Notification.maxNotifyCount; i++) {
				root.savedNotify[0].destroy();
				root.savedNotify.splice(0, 1);
			}
		}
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
