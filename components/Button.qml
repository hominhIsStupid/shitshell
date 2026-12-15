import QtQuick
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    property alias text: st.text
    property var onClick: null
    property string color: Const.Colors.bg
    property string hoverColor: Const.Colors.bgHover

    RoundedWidget {
        color: ma.containsMouse ? root.hoverColor : root.color
        child: StyledText {
            id: st
            text: "Button"
        }
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton
        hoverEnabled: true
        onClicked: {
            try {
                if (root.onClick)
                    root.onClick();
            } catch (error) {
                console.warn(error);
            }
        }
    }
}
