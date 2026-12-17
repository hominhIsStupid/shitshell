import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    child: RowLayout {
        Repeater {
            model: Hypr.workspaces

            delegate: Button {
                id: root
                required property var modelData

                padding: root.modelData.focused ? Const.Workspaces.focusedMargin : Const.Widget.margin
                radius: Const.Workspaces.radius
                color: {
                    const colors = [Const.Colors.blue, Const.Colors.green, Const.Colors.purple];
                    const rem = root.modelData.monitor % colors.length;
                    if (Number.isNaN(rem))
                        return Const.Colors.fg;
                    return colors[rem];
                }
                hoverColor: root.color

                content: StyledText {
                    text: root.modelData.id
                    color: Const.Colors.bg
                }

                onLeftClicked: {
                    Hypr.focusWorkspace(root.modelData.id);
                }
            }
        }
    }
}
