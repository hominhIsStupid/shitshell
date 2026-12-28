import Quickshell.Widgets
import QtQuick
import "../Constants.js" as Const

Rectangle {
    id: root
    required property Item child
    property real margin: Const.Widget.margin
    property real verticalMargin: 0
    property alias leftMargin: mwm.leftMargin
    property alias rightMargin: mwm.rightMargin
    property alias topMargin: mwm.topMargin
    property alias bottomMargin: mwm.bottomMargin

    radius: Const.Widget.radius
    color: Const.Widget.color
    children: [root.child]

    MarginWrapperManager {
        id: mwm
        leftMargin: root.margin
        rightMargin: root.margin
        topMargin: root.verticalMargin
        bottomMargin: root.verticalMargin
        child: root.child
    }
}
