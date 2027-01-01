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
	margin: 2

	content: RowLayout {
		spacing: 1

		StyledText {
			text: {
				if (Battery.isCharging)
					return Const.Battery.chargingIcon;

				return Const.getIconFromValue(Battery.percentage, Const.Battery.iconList);
			}
			color: Battery.state === "Charging" ? Const.Colors.green : Const.Colors.fg
		}

		StyledText {
			text: `${Battery.percentage * 100}%`.padEnd(4, " ")
		}
	}

	onLeftClicked: {
		menuBattery.active = true;
		MenuState.toggleMenu(menuBattery.item, Window.window, root);
	}

	LazyLoader {
		id: menuBattery

		MenuBattery {}
	}
}
