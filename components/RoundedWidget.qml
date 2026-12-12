import Quickshell.Widgets
import QtQuick
import "../Constants.js" as Const

Rectangle {
    id: root
    required property Item child
    property real margin: Const.Widget.margin

    radius: Const.Widget.radius
    color: Const.Widget.color

    MarginWrapperManager {
        leftMargin: root.margin
        rightMargin: root.margin
    }

    children: [root.child]
}
