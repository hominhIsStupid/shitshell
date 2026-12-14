import Quickshell.Widgets
import QtQuick
import "../Constants.js" as Const

Rectangle {
    id: root
    required property Item child
    property real margin: Const.Widget.margin

    radius: Const.Widget.radius
    color: Const.Widget.color
    children: [root.child]

    MarginWrapperManager {
        leftMargin: root.margin
        rightMargin: root.margin
        child: root.child
    }
}
