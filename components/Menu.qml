import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick
import "../Constants.js" as Const

PopupWindow {
    id: root

    required property PanelWindow panel
    required property Item child

    anchor.window: panel
    anchor.rect.x: panel.width / 2 - root.width / 2
    anchor.rect.y: panel.height
    visible: root.child
    color: "transparent"
    implicitWidth: rec.width || 500
    implicitHeight: rec.height || 300

    Rectangle {
        id: rec
        radius: Const.Menu.radius
        color: Const.Menu.color
        children: [root.child]

        MarginWrapperManager {
            margin: Const.Menu.margin
            child: root.child
        }
    }
}
