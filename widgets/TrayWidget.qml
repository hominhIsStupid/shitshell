import "../Constants.js" as Const
import "../components/"
import "../menus/"
import "../singletons/"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray

RoundedWidget {
	id: root

	required property PanelWindow panel

	child: RowLayout {
		Repeater {
			model: Tray.trayItem

			delegate: Button {
				id: rpt

				required property SystemTrayItem modelData

				implicitHeight: Const.Tray.iconSize || 1
				implicitWidth: Const.Tray.iconSize || 1
				radius: rpt.height

				content: Image {
					asynchronous: true
					source: rpt.modelData.icon
					sourceSize.width: rpt.height
					sourceSize.height: rpt.width
				}

				onLeftClicked: {
					// rpt.modelData.display(root.panel, root.panel.width / 2, root.panel.height);
					Tray.currentTrayMenu = rpt.modelData.menu;
					menuTray.active = true;
					MenuState.toggleMenu(menuTray.item, Window.window, rpt);
				}

				LazyLoader {
					id: menuTray

					MenuTray {}
				}
			}
		}
	}
}
