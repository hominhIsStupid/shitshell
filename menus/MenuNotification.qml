pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../types/"
import "../Constants.js" as Const

Item {
    id: root
    readonly property var setting: Const.Notification
    readonly property list<SavedNotify> savedNotify: NotificationCenter.savedNotify

    implicitHeight: childrenRect.height || 1
    implicitWidth: 300

    ColumnLayout {
        width: root.width

        StyledText {
            visible: root.savedNotify.length <= 0
            Layout.alignment: Qt.AlignHCenter
            text: "No notification"
        }

        Repeater {
            model: root.savedNotify
            delegate: RoundedWidget {
                id: rpt
                required property var modelData

                Layout.fillWidth: true
                color: Const.Colors.bg

                child: ColumnLayout {
                    id: main

                    RowLayout {
                        StyledText {
                            font.bold: true
                            text: rpt.modelData.appName
                        }

                        Button {
                            id: del
                            x: main.width - del.width
                            margin: 5
                            verticalMargin: 2
                            text: "󰩺"

                            onLeftClicked: {
                                NotificationCenter.removeNotify(rpt.modelData.id);
                            }
                        }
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
