import QtQuick
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    property alias text: st.text
    property string color: Const.Colors.bg
    property string hoverColor: Const.Colors.bgHover
    property alias padding: rw.margin
    property alias radius: rw.radius
    property Item content: StyledText {
        id: st
        text: "Button"
    }

    signal leftClicked(MouseEvent mouse)
    signal rightClicked(MouseEvent mouse)

    RoundedWidget {
        id: rw
        color: ma.containsMouse ? root.hoverColor : root.color
        margin: root.padding
        child: root.content
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        hoverEnabled: true
        onClicked: mouse => {
            try {
                if (mouse.button === Qt.LeftButton)
                    root.leftClicked(mouse);
                else if (mouse.button === Qt.RightButton)
                    root.rightClicked(mouse);
            } catch (error) {
                console.warn(error);
            }
        }
    }
}
