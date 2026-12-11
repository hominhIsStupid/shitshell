import Quickshell
import QtQuick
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

    implicitHeight: middle.child.height

    RoundedWidget {
        id: middle
        x: root.width / 2 - middle.child.width / 2
        child: Clock {}
    }
}
