import "../Constants.js" as Const
import "../components/"
import "../menus/"
import "../singletons/"
import QtQuick
import QtQuick.Layouts
import Quickshell

Button {
	id: root

	color: Const.Colors.bgStorm
	hoverColor: Const.Colors.bgStormHover
	visible: Brightness.isBrightnessAvailable
	margin: 2

	content: RowLayout {
		spacing: 1

		StyledText {
			text: {
				Const.getIconFromValue(Brightness.currentPercent, Const.Brightness.iconList);
			}
		}

		StyledText {
			text: `${Const.getPercent(Brightness.currentPercent)}%`.padEnd(4, " ")
		}
	}

	onWheel: wheel => {
		const sign = (wheel.angleDelta.y / Math.abs(wheel.angleDelta.y)) >= 0 ? "+" : "-";
		Brightness.setBrightness(`5%` + sign);
	}
	onLeftClicked: {
		menuBrightness.active = true;
		MenuState.toggleMenu(menuBrightness.item, Window.window, root);
	}

	LazyLoader {
		id: menuBrightness

		MenuBrightness {}
	}
}
