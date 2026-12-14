import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    ColumnLayout {
        spacing: 0

        StyledText {
            text: `Current State: ${Battery.state}`
        }

        StyledText {
            text: {
                let formatted = `Change Rate: ${Const.roundToDecimal(Battery.changeRate)}W `;
                if (Battery.state === "Charging") {
                    formatted += `(${Const.formatTime(Battery.timeToFull)})`;
                } else if (Battery.state === "Discharging") {
                    formatted += `(${Const.formatTime(Battery.timeToEmpty)})`;
                }
                return formatted;
            }
            visible: ["Charging", "Discharging"].includes(Battery.state)
        }

        StyledText {
            text: `Health: ${Const.roundToDecimal(Battery.healthPercentage)}%`
            visible: Battery.healthSupported
        }

        RowLayout {
            StyledText {
                text: "Power Profile:"
            }

            Item {
                implicitHeight: childrenRect.height
                implicitWidth: childrenRect.width

                RoundedWidget {
                    color: ma.containsMouse ? Const.Colors.bgHover : Const.Colors.bg
                    child: StyledText {
                        text: Battery.currentProfile
                    }
                }

                MouseArea {
                    id: ma
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    acceptedButtons: Qt.LeftButton
                    hoverEnabled: true
                    onClicked: {
                        Battery.cycleProfiles()
                    }
                }
            }
        }
    }
}
