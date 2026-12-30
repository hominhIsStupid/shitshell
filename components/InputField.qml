import "../Constants.js" as Const
import QtQuick
import QtQuick.Controls

Item {
	id: root

	property alias placeholderText: tf.placeholderText
	property bool isPassword: false
	property alias text: tf.text

	signal accepted(string content)

	implicitHeight: childrenRect.height
	implicitWidth: childrenRect.width

	TextField {
		id: tf

		color: Const.InputField.textColor
		font.pointSize: Const.Font.size
		font.family: Const.Font.family
		placeholderText: "Placeholder"
		placeholderTextColor: Const.InputField.placeholderColor
		echoMode: root.isPassword ? TextInput.Password : TextInput.Normal
		passwordCharacter: "*"

		background: Rectangle {
			radius: Const.InputField.radius
			color: Const.InputField.bg
			border.color: Const.InputField.borderColor
			border.width: Const.InputField.borderWidth
			implicitWidth: root.implicitWidth
		}

		onAccepted: {
			root.accepted(tf.text);
		}
	}
}
