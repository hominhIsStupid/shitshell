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
                readonly property var col: {
                    const colors = [Const.Colors.blue, Const.Colors.green, Const.Colors.purple];
                    const colorsHover = [Const.Colors.blueHover, Const.Colors.greenHover, Const.Colors.purpleHover];
                    const rem = root.modelData.monitor % colors.length;
                    if (Number.isNaN(rem) || !Number.isFinite(rem) || rem < 0)
                        return {
                            normal: Const.Colors.fgDark,
                            hover: Const.Colors.fg
                        };
                    return {
                        normal: colors[rem],
                        hover: colorsHover[rem]
                    };
                }

                margin: root.modelData.focused ? Const.Workspaces.focusedMargin : Const.Widget.margin
                radius: Const.Workspaces.radius
                color: root.col.normal
                hoverColor: root.col.hover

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
