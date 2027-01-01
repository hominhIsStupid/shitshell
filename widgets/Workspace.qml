import "../Constants.js" as Const
import "../components/"
import "../singletons/"
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RoundedWidget {
	child: RowLayout {
		Repeater {
			model: Hypr.hyprlandWorkspaces

			delegate: Button {
				id: root

				required property HyprlandWorkspace modelData
				readonly property var col: {
					const colors = [Const.Colors.blue, Const.Colors.green, Const.Colors.purple];
					const colorsHover = [Const.Colors.blueHover, Const.Colors.greenHover, Const.Colors.purpleHover];
					const rem = (root.modelData?.monitor?.id || 0) % colors.length;
					if (Number.isNaN(rem) || !Number.isFinite(rem) || rem < 0)
						return {
							"normal": Const.Colors.fgDark,
							"hover": Const.Colors.fg
						};

					return {
						"normal": colors[rem],
						"hover": colorsHover[rem]
					};
				}

				visible: root.modelData.toplevels.values.length > 0 || root.modelData.focused || root.modelData.active
				margin: root.modelData.focused ? Const.Workspaces.focusedMargin : Const.Widget.margin
				radius: Const.Workspaces.radius
				color: root.col.normal || ""
				hoverColor: root.col.hover || ""

				Behavior on margin {
					NumberAnimation {
						duration: 100
					}
				}
				content: StyledText {
					text: root.modelData.id
					color: Const.Colors.bg
				}

				onLeftClicked: {
					root.modelData.activate();
				}
			}
		}
	}
}
