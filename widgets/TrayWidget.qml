import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    child: RowLayout {
        Repeater {
            model: Tray.trayItem
            delegate: Button {
                id: rpt
                required property SystemTrayItem modelData

                implicitHeight: Const.Tray.iconSize || 1
                implicitWidth: Const.Tray.iconSize || 1

                content: Image {
                    asynchronous: true
                    source: rpt.modelData.icon
                    sourceSize.width: rpt.height
                    sourceSize.height: rpt.width
                }
            }
        }
    }
}
