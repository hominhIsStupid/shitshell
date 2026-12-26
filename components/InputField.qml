import QtQuick
import QtQuick.Controls
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    property alias placeholderText: tf.placeholderText
    property bool isPassword: false
    property alias text: tf.text
    signal accepted(content: string)

    TextField {
        id: tf
        color: Const.InputField.textColor
        font.pointSize: Const.Font.size
        font.family: Const.Font.family
        placeholderText: "Placeholder"
        placeholderTextColor: Const.InputField.placeholderColor
        echoMode: root.isPassword ? TextInput.Password : TextInput.Normal
        passwordCharacter: "*"

        onAccepted: {
            root.accepted(tf.text);
        }

        background: Rectangle {
            radius: Const.InputField.radius
            color: Const.InputField.bg
            border.color: Const.InputField.borderColor
            border.width: Const.InputField.borderWidth
            implicitWidth: root.implicitWidth
        }
    }
}
