pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Widgets
// import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../Constants.js" as Const

LazyLoader {
    id: root

    required property PanelWindow panel
    property var notify: NotificationCenter.lastestNotify

    active: NotificationCenter.lastestNotify

    Component.onCompleted: {
        console.log(JSON.stringify(root.notify))
        console.log(root.active)
    }

    PopupWindow {
        anchor.window: root.panel
        anchor.rect.x: root.panel.width
        anchor.rect.y: root.panel.height
        color: "transparent"
        visible: root.notify
        implicitWidth: rw.width || 100
        implicitHeight: rw.height || 40

        RoundedWidget {
            id: rw
            border.width: 5
            border.color: Const.Colors.bg

            child: ColumnLayout {
                    StyledText {
                        text: root.notify?.appName || ""
                    }

                    StyledText {
                        text: root.notify?.summary || ""
                    }

                    StyledText {
                        text: root.notify?.body || ""
                    }
                }
        }
    }
}
