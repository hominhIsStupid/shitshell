import Quickshell
import QtQuick
import QtQuick.Layouts
import "../components/"
import "../widgets/"

PanelWindow {
    id: root

    anchors {
        top: true
        left: true
        right: true
    }

    color: "transparent"

    implicitHeight: middle.height

    RowLayout {
        id: middle

        x: root.width / 2 - middle.width / 2
        y: root.height / 2 - middle.height / 2

        Workspace {}
        Clock {}
    }
}
