import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    id: root

    Item {
        visible: false

        MenuBattery {
            id: menuBattery
        }
        MenuNetwork {
            id: menuNetwork
        }
    }

    child: RowLayout {
        spacing: Const.System.spacing

        Item {
            implicitHeight: childrenRect.height
            implicitWidth: childrenRect.width

            RowLayout {
                spacing: 2

                StyledText {
                    text: {
                        const battery = Const.System.Battery;

                        if (Battery.isCharging)
                            return battery.chargingIcon;

                        for (const i of battery.iconByPercentage) {
                            if (Battery.percentage <= i.percent)
                                return i.icon;
                        }
                    }
                }

                StyledText {
                    text: `${Battery.percentage * 100}%`
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton
                onClicked: {
                    MenuState.toggleMenu(menuBattery);
                }
            }
        }

        Item {
            implicitHeight: childrenRect.height
            implicitWidth: childrenRect.width

            StyledText {
                text: {
                    const networkC = Const.System.Network;

                    if (!Network.wifiEnabled) {
                        return networkC.wifiOffIcon;
                    }

                    const wifi = Network.connectedWifi;
                    const signalStrength = Number(wifi?.signalStrength);

                    if (isNaN(signalStrength) || signalStrength <= 0) {
                        return networkC.noInternetIcon;
                    }

                    for (const i of networkC.iconByStrength) {
                        if (signalStrength <= i.strength)
                            return i.icon;
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton
                onClicked: {
                    MenuState.toggleMenu(menuNetwork);
                }
            }
        }
    }
}
