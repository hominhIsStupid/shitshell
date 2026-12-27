import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import "../components/"
import "../widgets/"
import "../singletons/"
import "../Constants.js" as Const

PanelWindow {
    id: root

    anchors {
        top: true
        left: true
        right: true
    }

    color: "transparent"

    implicitHeight: Math.max(middle.height, Math.max(rightSide.height, leftSide.height)) + 2

    RowLayout {
        id: middle

        x: root.width / 2 - middle.width / 2
        y: root.height / 2 - middle.height / 2

        Clock {}
    }

    RowLayout {
        id: leftSide

        x: root.width / 2 - middle.width / 2 - leftSide.width - Const.Bar.gap
        y: root.height / 2 - leftSide.height / 2

        Workspace {}
        TrayWidget {
            panel: root
        }
    }

    RowLayout {
        id: rightSide

        x: root.width / 2 + middle.width / 2 + Const.Bar.gap
        y: root.height / 2 - rightSide.height / 2

        System {}
        NotificationWidget {}
    }

    Menu {
        panel: root
        content: MenuState.menuContent
    }
}
