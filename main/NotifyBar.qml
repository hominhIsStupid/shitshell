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

    implicitHeight: 1

    NotifyPopup {
        panel: root
    }
}
