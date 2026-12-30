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
	implicitHeight: 1

	anchors {
		top: true
		left: true
		right: true
	}

	NotifyPopup {
		panel: root
	}
}
