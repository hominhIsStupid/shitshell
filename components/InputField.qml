import QtQuick
import QtQuick.Controls
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: root.fullWidth ? parent.width : childrenRect.width

    property alias placeholderText: tf.placeholderText
    property bool isPassword: false
    property bool fullWidth: false
    // Litterially have no idea how to make signal return value
    property alias content: tf.text
    signal accepted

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
            root.accepted();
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
