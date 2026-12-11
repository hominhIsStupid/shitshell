import Quickshell.Widgets
import QtQuick
import "../Constants.js" as Const

Item {
    id: root
    default required property Item child

    Rectangle {

        radius: Const.Widget.radius
        color: Const.Widget.color

        MarginWrapperManager {
            leftMargin: Const.Widget.margin.left
            rightMargin: Const.Widget.margin.right
        }

        children: [root.child]
    }
}
