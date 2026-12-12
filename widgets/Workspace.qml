import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    child: RowLayout {
        Repeater {
            model: Hypr.workspaces

            RoundedWidget {
                id: rw
                required property var modelData

                margin: rw.modelData.focused ? Const.Workspaces.focusedMargin : Const.Widget.margin
                radius: Const.Workspaces.radius
                color: {
                    const colors = [Const.Colors.blue, Const.Colors.green, Const.Colors.purple];
                    const rem = rw.modelData.monitor % colors.length;
                    if (Number.isNaN(rem))
                        return Const.Colors.fg;
                    return colors[rem];
                }

                child: StyledText {
                    text: rw.modelData.id
                    color: Const.Colors.bg
                }
            }
        }
    }
}
