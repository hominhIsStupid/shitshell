import "../Constants.js" as Const
import QtQuick

Item {
	id: root

	property string placeholderText: "Placeholder"
	property bool isPassword: false
	property bool shownPlaceholder: ti.text === ""
	property bool blockInteract: false
	property bool clearOnAccept: false

	signal accepted(string text)

	implicitHeight: rw.implicitHeight
	implicitWidth: rw.implicitWidth

	RoundedWidget {
		id: rw

		border.color: Const.InputField.borderColor
		border.width: Const.InputField.borderWidth
		radius: Const.InputField.radius
		color: Const.InputField.bg
		anchors.fill: parent

		child: Item {
			implicitHeight: Math.max(ti.implicitHeight, placeholder.implicitHeight)
			implicitWidth: Math.max(ti.implicitWidth, placeholder.implicitWidth)

			StyledText {
				id: placeholder

				color: Const.InputField.placeholderColor
				text: root.placeholderText
				visible: root.shownPlaceholder
				z: -1
			}

			TextInput {
				id: ti

				anchors.fill: parent
				readOnly: root.blockInteract
				color: root.shownPlaceholder ? Const.InputField.placeholderColor : Const.InputField.textColor
				font.pointSize: Const.Font.size
				font.family: Const.Font.family
				echoMode: root.isPassword ? TextInput.Password : TextInput.Normal
				passwordCharacter: "*"
				z: 10

				onAccepted: {
					root.accepted(ti.text);
					if (root.clearOnAccept)
						ti.clear();
				}
			}
		}
	}

	MouseArea {
		anchors.fill: parent
		cursorShape: root.blockInteract ? Qt.ArrowCursor : Qt.IBeamCursor
		acceptedButtons: Qt.LeftButton
		z: -1

		onClicked: {
			console.log("Clicked");
			if (root.shownPlaceholder) {
				root.shownPlaceholder = false;
			}
		}
	}
}
