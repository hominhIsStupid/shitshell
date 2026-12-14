import Quickshell
import Quickshell.Widgets
import QtQuick
import "../Constants.js" as Const

PopupWindow {
    id: root

    required property PanelWindow panel
    required property Item child
    property alias bgColor: rec.color

    anchor.window: panel
    anchor.rect.x: panel.width
    anchor.rect.y: panel.height
    visible: root.child
    color: "transparent"
    implicitWidth: rec.width || 100
    implicitHeight: rec.height || 40

    Rectangle {
        id: rec
        radius: Const.Popup.radius
        color: Const.Colors.bgStorm
        children: [root.child]

        MarginWrapperManager {
            margin: Const.Popup.margin
            child: root.child
        }
    }
}
