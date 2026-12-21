import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    id: root
    readonly property var setting: Const.Notification

    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    ColumnLayout {
        Repeater {
            model: [...NotificationCenter.savedNotify]
            delegate: RoundedWidget {
                id: rpt
                required property var modelData

                color: Const.Colors.bg

                child: ColumnLayout {
                    StyledText {
                        text: rpt.modelData.appName
                    }

                    StyledText {
                        text: rpt.modelData.summary
                    }

                    StyledText {
                        text: rpt.modelData.body
                    }
                }
            }
        }
    }
}