pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    property bool showDetail: false
    property bool showFocusedDetail: false

    ColumnLayout {
        RowLayout {
            StyledText {
                text: "Wifi:"
            }

            Button {
                text: Network.wifiEnabled ? "On" : "Off"
                onClick: function () {
                    Network.toggleWifiEnable();
                }
            }
        }

        ColumnLayout {
            visible: Network.wifiEnabled && Network.connectedWifi
            spacing: 1

            StyledText {
                text: `Connected to: ${Network.connectedWifi?.name}`
            }

            Button {
                text: `${root.showDetail ? "Hide" : "Show"} Detail`
                onClick: function () {
                    root.showDetail = !root.showDetail;
                }
            }

            RoundedWidget {
                visible: root.showDetail
                color: Const.Colors.bg
                child: ColumnLayout {
                    StyledText {
                        text: `Name: ${Network.connectedWifi?.name}`
                    }

                    StyledText {
                        text: `Strength: ${Network.connectedWifi?.signalStrength}`
                    }

                    StyledText {
                        text: `Security: ${Network.getSecurityType(Network.connectedWifi?.security)}`
                    }
                }
            }

            RowLayout {
                Button {
                    text: "Disconnect"
                    onClick: function () {
                        Network.disconnect(Network.connectedWifi);
                    }
                }

                Button {
                    text: "Forget"
                    onClick: function () {
                        Network.forgetWifi(Network.connectedWifi);
                    }
                }
            }
        }

        RowLayout {
            visible: Network.wifiEnabled

            StyledText {
                text: "Wifi Scanner:"
            }

            Button {
                text: `${Network.scannerEnabled ? "On" : "Off"}`
                onClick: function () {
                    Network.toggleWifiScanner();
                }
            }
        }

        ColumnLayout {
            visible: Network.wifiEnabled
            spacing: 5

            StyledText {
                text: "Avaiable Networks:"
            }

            Repeater {
                model: Network.sortedWifiNetworks

                delegate: Item {
                    id: repeaterRoot
                    required property var modelData

                    visible: repeaterRoot.modelData != Network.connectedWifi
                    implicitHeight: childrenRect.height
                    implicitWidth: childrenRect.width

                    ColumnLayout {
                        spacing: 1

                        RowLayout {
                            Button {
                                visible: repeaterRoot.modelData.name
                                text: {
                                    const formatted = repeaterRoot.modelData.name;
                                    const signalStrength = Number(repeaterRoot.modelData.signalStrength);
                                    const networkC = Const.System.Network;

                                    if (isNaN(signalStrength) || signalStrength <= 0) {
                                        return networkC.noInternetIcon + " " + formatted;
                                    }

                                    for (const i of networkC.iconByStrength) {
                                        if (signalStrength <= i.strength)
                                            return i.icon + " " + formatted;
                                    }
                                }
                                onClick: function () {
                                    if (Network.focusedWifi !== repeaterRoot.modelData) {
                                        Network.focusedWifi = repeaterRoot.modelData;
                                        root.showFocusedDetail = true;
                                    } else {
                                        root.showFocusedDetail = !root.showFocusedDetail;
                                    }
                                }
                            }

                            Button {
                                visible: root.showFocusedDetail && repeaterRoot.modelData == Network.focusedWifi
                                text: Network.connectingWifi ? "Cancel" : "Connect"
                                onClick: function () {
                                    if (Network.connectingWifi) {
                                        Network.cancelConnection();
                                    } else
                                        Network.connectToWifi(repeaterRoot.modelData);
                                }
                            }

                            Button {
                                visible: root.showFocusedDetail && repeaterRoot.modelData == Network.focusedWifi
                                text: "Forget"
                                onClick: function () {
                                    if (repeaterRoot.modelData.known)
                                        Network.forgetWifi(repeaterRoot.modelData);
                                }
                            }
                        }

                        InputField {
                            id: password
                            fullWidth: true
                            isPassword: true
                            placeholderText: "Password"
                            visible: Network.connectingRequirePassword && repeaterRoot.modelData == Network.focusedWifi
                            onAccepted: {
                                Network.connectWithPassword(repeaterRoot.modelData, password.content);
                            }
                        }

                        RoundedWidget {
                            color: Const.Colors.bg
                            visible: root.showFocusedDetail && repeaterRoot.modelData == Network.focusedWifi
                            child: ColumnLayout {
                                StyledText {
                                    visible: Network.connectingWifi && repeaterRoot.modelData == Network.focusedWifi
                                    text: `State: ${Network.getState(repeaterRoot.modelData)}`
                                }

                                StyledText {
                                    text: `Strength: ${repeaterRoot.modelData.signalStrength}`
                                }

                                StyledText {
                                    text: `Known: ${repeaterRoot.modelData.known}`
                                }

                                StyledText {
                                    text: `Security: ${Network.getSecurityType(repeaterRoot.modelData.security)}`
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
