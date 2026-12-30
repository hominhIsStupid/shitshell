import "../Constants.js" as Const
import "../components/"
import "../singletons/"
import QtQuick
import QtQuick.Layouts

Item {
	implicitHeight: childrenRect.height
	implicitWidth: childrenRect.width
	visible: Brightness.isBrightnessAvailable

	ColumnLayout {
		StyledText {
			text: `Brightness: ${Brightness.currentPoint}/${Brightness.maxPoint} (${Const.getPercent(Brightness.currentPercent)}%)`
		}

		Item {
			implicitHeight: childrenRect.height + 2
			implicitWidth: scroolbase.implicitWidth + scroolknob.width

			Rectangle {
				id: scroolbase

				implicitWidth: 200
				implicitHeight: 5
				radius: 5
				color: Const.Colors.fgDark

				Rectangle {
					implicitHeight: scroolbase.height
					implicitWidth: Brightness.currentPercent * scroolbase.implicitWidth
					radius: scroolbase.radius
					color: Const.Colors.blue
				}

				Rectangle {
					id: scroolknob

					x: Brightness.currentPercent * scroolbase.width - scroolknob.width / 2
					y: -scroolbase.height / 2
					implicitHeight: scroolbase.height * 2
					implicitWidth: scroolbase.height * 2
					radius: scroolbase.height
				}

				MouseArea {
					id: scroolma

					implicitHeight: scroolbase.height + 5
					implicitWidth: scroolbase.width
					y: -scroolma.height / 2
					acceptedButtons: Qt.LeftButton

					onPressed: mouse => {
						const percent = Const.clamp(mouse.x / scroolbase.width, 0, 1) * 100;
						Brightness.setBrightness(`${percent}%`);
					}
					onPositionChanged: mouse => {
						const percent = Const.clamp(mouse.x / scroolbase.width, 0, 1) * 100;
						Brightness.setBrightness(`${percent}%`);
					}
					onWheel: wheel => {
						const sign = (wheel.angleDelta.y / Math.abs(wheel.angleDelta.y)) >= 0 ? "+" : "-";
						Brightness.setBrightness(`5%` + sign);
					}
				}
			}
		}
	}
}
