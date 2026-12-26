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
                onLeftClicked: {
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
                onLeftClicked: {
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
                    onLeftClicked: {
                        Network.disconnect(Network.connectedWifi);
                    }
                }

                Button {
                    text: "Forget"
                    onLeftClicked: {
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
                onLeftClicked: {
                    Network.toggleWifiScanner();
                }
            }
        }

        ColumnLayout {
            visible: Network.wifiEnabled && Network.scannerEnabled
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

                        Button {
                            visible: !!repeaterRoot.modelData?.name
                            text: {
                                const formatted = repeaterRoot.modelData?.name || "Unknown";
                                const signalStrength = Number(repeaterRoot.modelData?.signalStrength);
                                const networkC = Const.Network;

                                if (isNaN(signalStrength) || signalStrength <= 0) {
                                    return networkC.noInternetIcon + " " + formatted;
                                }

                                for (const i of networkC.iconByStrength) {
                                    if (signalStrength <= i.strength)
                                        return i.icon + " " + formatted;
                                }
                            }
                            onLeftClicked: {
                                if (Network.focusedWifi !== repeaterRoot.modelData) {
                                    Network.focusedWifi = repeaterRoot.modelData;
                                    root.showFocusedDetail = true;
                                } else {
                                    root.showFocusedDetail = !root.showFocusedDetail;
                                }
                            }
                        }

                        RowLayout {
                            Button {
                                readonly property bool isConnecting: Network.getState(Network.connectingWifi) === "Connecting"
                                visible: root.showFocusedDetail && repeaterRoot.modelData == Network.focusedWifi
                                text: {
                                    if (isConnecting)
                                        return "Cancel";

                                    if (Network.connectingRequirePassword)
                                        return "Connect";

                                    return "Connect";
                                }
                                onLeftClicked: {
                                    if (isConnecting)
                                        return Network.cancelConnection();

                                    if (Network.connectingRequirePassword)
                                        return Network.connectWithPassword(repeaterRoot.modelData, password.content);

                                    return Network.connectToWifi(repeaterRoot.modelData);
                                }
                            }

                            Button {
                                visible: root.showFocusedDetail && repeaterRoot.modelData.known && repeaterRoot.modelData == Network.focusedWifi
                                text: "Forget"
                                onLeftClicked: {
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
                                    text: `Strength: ${repeaterRoot.modelData?.signalStrength || 0}`
                                }

                                StyledText {
                                    text: `Known: ${!!repeaterRoot.modelData?.known}`
                                }

                                StyledText {
                                    text: {
                                        let format = "Security: ";
                                        if (repeaterRoot.modelData?.security) {
                                            format += Network.getSecurityType(repeaterRoot.modelData?.security);
                                        } else {
                                            format += "Unknown";
                                        }
                                        return format;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
