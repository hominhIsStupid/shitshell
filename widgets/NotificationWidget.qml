import Quickshell
import QtQuick
import "../components/"
import "../singletons/"
import "../menus/"
import "../Constants.js" as Const

Button {
    id: root

    readonly property var savedNotify: [...NotificationCenter.savedNotify]
    readonly property var setting: Const.Notification

    content: RoundedWidget {
        child: StyledText {
            text: NotificationCenter.savedNotify.length > 0 ? root.setting.badgeIcon : root.setting.widgetIcon
        }
    }

    LazyLoader {
        id: menuNotification
        MenuNotification {}
    }

    onRightClicked: {
        menuNotification.active = true
        MenuState.toggleMenu(menuNotification.item, Window.window)
    }
}
