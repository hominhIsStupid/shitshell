import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    ColumnLayout {
        spacing: 2

        StyledText {
            text: `Current State: ${Battery.state}`
        }

        StyledText {
            text: {
                let formatted = `Change Rate: ${Const.getPercent(Battery.changeRate)}W `;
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
            visible: Battery.healthSupported
            text: `Health: ${Number(Battery.healthPercentage).toFixed(3)}%`
        }

        StyledText {
            visible: Battery.degradationReason !== "Invalid"
            text: `Degradation Reason: ${Battery.degradationReason}`
        }

        RowLayout {
            StyledText {
                text: "Power Profile:"
            }

            Button {
                text: Battery.currentProfile
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Battery.cycleProfiles();
                }
            }
        }

        RowLayout {
            visible: Battery.isInhibitorAvailable

            StyledText {
                text: "Idle Inhibitor:"
            }

            Button {
                text: Battery.isInhibitorRunning ? "On" : "Off"
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Battery.toggleInhibitor();
                }
            }
        }
    }
}
