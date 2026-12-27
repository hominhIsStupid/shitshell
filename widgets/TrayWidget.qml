import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    id: root

    required property PanelWindow panel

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

                onLeftClicked: {
                    rpt.modelData.display(root.panel, root.panel.width / 2, root.panel.height);
                }
            }
        }
    }
}
