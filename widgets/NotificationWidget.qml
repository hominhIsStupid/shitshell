import Quickshell
import QtQuick
import "../components/"
import "../singletons/"
import "../Constants.js" as Const

Button {
	id: root

	readonly property var unreadNotify: [...NotificationCenter.unreadNotify]
	readonly property var setting: Const.Notification

	content: RoundedWidget {
		child: StyledText {
			text: NotificationCenter.unreadNotify.length > 0 ? root.setting.badgeIcon : root.setting.widgetIcon
		}
	}

	onLeftClicked: {
		NotificationCenter.readAllNotify();
		MenuState.createMenuContent("../menus/MenuNotification.qml", root, Window.window);
	}
}
