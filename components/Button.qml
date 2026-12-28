import QtQuick
import QtQuick.Layouts
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: rw.implicitHeight
    implicitWidth: rw.implicitWidth

    property alias text: st.text
    property string color: Const.Colors.bg
    property string hoverColor: Const.Colors.bgHover
    property alias margin: rw.margin
    property alias verticalMargin: rw.verticalMargin
    property alias radius: rw.radius
    property alias leftMargin: rw.leftMargin
    property alias rightMargin: rw.rightMargin
    property alias topMargin: rw.topMargin
    property alias bottomMargin: rw.bottomMargin
    property bool blockInteract: false
    property Item content: StyledText {
        id: st
        text: "Button"
    }

    signal leftClicked(MouseEvent mouse)
    signal rightClicked(MouseEvent mouse)
    signal wheel(WheelEvent wheel)

    RoundedWidget {
        id: rw
        anchors.fill: parent
        color: ma.containsMouse && !root.blockInteract ? root.hoverColor : root.color
        margin: 0
        verticalMargin: 0
        child: root.content
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        cursorShape: root.blockInteract ? Qt.ArrowCursor : Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        hoverEnabled: true
        onClicked: mouse => {
            if (root.blockInteract)
                return;
            try {
                if (mouse.button === Qt.LeftButton)
                    root.leftClicked(mouse);
                else if (mouse.button === Qt.RightButton)
                    root.rightClicked(mouse);
            } catch (error) {
                console.warn(error);
            }
        }
        onWheel: wheel => {
            if (root.blockInteract)
                return;
            root.wheel(wheel);
        }
    }
}
