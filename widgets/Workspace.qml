import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    child: RowLayout {
        Repeater {
            model: Hypr.workspaces

            delegate: Item {
                id: root
                required property var modelData

                implicitHeight: rw.height
                implicitWidth: rw.width

                RoundedWidget {
                    id: rw

                    margin: root.modelData.focused ? Const.Workspaces.focusedMargin : Const.Widget.margin
                    radius: Const.Workspaces.radius
                    color: {
                        const colors = [Const.Colors.blue, Const.Colors.green, Const.Colors.purple];
                        const rem = root.modelData.monitor % colors.length;
                        if (Number.isNaN(rem))
                            return Const.Colors.fg;
                        return colors[rem];
                    }

                    child: StyledText {
                        id: t
                        text: root.modelData.id
                        color: Const.Colors.bg
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    acceptedButtons: Qt.LeftButton
                    onClicked: {
                        Hypr.focusWorkspace(root.modelData.id);
                    }
                }
            }
        }
    }
}
