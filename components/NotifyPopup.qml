pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../types/"
import "../Constants.js" as Const

LazyLoader {
	id: root

	required property PanelWindow panel
	readonly property list<SavedNotify> notify: NotificationCenter.shownNotify

	active: NotificationCenter.shownNotify

	PopupWindow {
		anchor.window: root.panel
		anchor.rect.x: root.panel.width
		anchor.rect.y: root.panel.height
		color: "transparent"
		visible: root.notify
		implicitWidth: cl1.width || 1
		implicitHeight: cl1.height || 1

		ColumnLayout {
			id: cl1

			width: 300

			Repeater {
				model: root.notify

				delegate: RoundedWidget {
					id: dlg

					required property SavedNotify modelData

					Layout.fillWidth: true
					margin: 5
					verticalMargin: 5
					border.width: 2
					border.color: Const.Colors.bg

					child: ColumnLayout {
						id: notifyMain

						RowLayout {
							StyledText {
								id: appName

								text: `${dlg.modelData?.appName}`
								font.bold: true
							}

							Button {
								id: del

								x: notifyMain.width - del.width
								margin: 5
								verticalMargin: 2
								text: Const.Notification.dismissPopupIcon

								onLeftClicked: {
									NotificationCenter.dismissNotify(dlg.modelData.notifyId);
									NotificationCenter.readNotify(dlg.modelData.notifyId);
								}
							}
						}

						StyledText {
							text: `${dlg.modelData?.summary}`
						}

						StyledText {
							text: `${dlg.modelData?.body}`
						}
					}
				}
			}
		}
	}
}
