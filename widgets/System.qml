import "../Constants.js" as Const
import "../components/"
import "../menus/"
import "../singletons/"
import QtQuick
import QtQuick.Layouts
import Quickshell

RoundedWidget {
	id: root

	child: RowLayout {
		spacing: Const.System.spacing

		BatteryWidget {}

		NetworkWidget {}

		AudioWidget {}

		BrightnessWidget {}
	}
}
