import "../Constants.js" as Const
import "../components/"
import "../singletons/"
import "../widgets/"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

PanelWindow {
	id: root

	color: "transparent"
	implicitHeight: Math.max(middle.height, Math.max(rightSide.height, leftSide.height)) + 2

	anchors {
		top: true
		left: true
		right: true
	}

	RowLayout {
		id: middle

		x: root.width / 2 - middle.width / 2
		y: root.height / 2 - middle.height / 2

		Clock {}
	}

	RowLayout {
		id: leftSide

		x: root.width / 2 - middle.width / 2 - leftSide.width - Const.Bar.gap
		y: root.height / 2 - leftSide.height / 2

		Workspace {}

		TrayWidget {
			panel: root
		}
	}

	RowLayout {
		id: rightSide

		x: root.width / 2 + middle.width / 2 + Const.Bar.gap
		y: root.height / 2 - rightSide.height / 2

		System {}

		NotificationWidget {}
	}

	Menu {
		panel: root
		content: MenuState.menuContent
	}

	NotifyPopup {
		panel: root
	}
}
