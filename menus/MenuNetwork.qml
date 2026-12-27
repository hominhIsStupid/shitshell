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
        spacing: 6

        RowLayout {
            StyledText {
                text: "Wifi:"
            }

            Button {
                text: Network.wifiEnabled ? "On" : "Off"
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Network.toggleWifiEnable();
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
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Network.toggleWifiScanner();
                }
            }
        }

        ColumnLayout {
            visible: Network.wifiEnabled && Network.connectedWifi
            spacing: 1

            StyledText {
                text: "Current Network: "
            }

            RowLayout {
                Button {
                    text: "Disconnect"
                    margin: 5
                    verticalMargin: 2
                    onLeftClicked: {
                        Network.disconnect(Network.connectedWifi);
                    }
                }

                Button {
                    text: "Forget"
                    margin: 5
                    verticalMargin: 2
                    onLeftClicked: {
                        Network.forgetWifi(Network.connectedWifi);
                    }
                }
            }

            RoundedWidget {
                color: Const.Colors.bg
                child: ColumnLayout {
                    StyledText {
                        text: `Name: ${Network.connectedWifi?.name}`
                    }

                    StyledText {
                        text: `Strength: ${Const.getPercent(Network.connectedWifi?.signalStrength)}%`
                    }

                    StyledText {
                        text: `Security: ${Network.getSecurityType(Network.connectedWifi?.security)}`
                    }
                }
            }
        }

        ColumnLayout {
            id: cl
            spacing: 1
            visible: Network.connectingWifi

            property bool connectAttempted: false

            StyledText {
                text: "Connection Attempt: "
            }

            StyledText {
                visible: cl.connectAttempted
                text: "Wrong Password"
                color: Const.Colors.red
            }

            Button {
                visible: Network.connectingRequirePassword
                text: Network.isConnecting ? "Connecting" : "Connect"
                blockInteract: Network.isConnecting

                onLeftClicked: {
                    cl.connectAttempted = true;
                    Network.connectWithPassword(Network.connectingWifi, password.text);
                }
            }

            InputField {
                id: password
                visible: Network.connectingRequirePassword
                implicitWidth: 200
                isPassword: true
                placeholderText: "Password"
                onAccepted: content => {
                    cl.connectAttempted = true;
                    Network.connectWithPassword(Network.connectingWifi, content);
                }
            }

            RoundedWidget {
                color: Const.Colors.bg
                child: ColumnLayout {
                    StyledText {
                        text: `Name: ${Network.connectingWifi?.name}`
                    }

                    StyledText {
                        text: `Strength: ${Const.getPercent(Network.connectingWifi?.signalStrength)}%`
                    }

                    StyledText {
                        text: `Security: ${Network.getSecurityType(Network.connectingWifi?.security)}`
                    }
                }
            }
        }

        ColumnLayout {
            visible: Network.wifiEnabled && Network.scannerEnabled
            spacing: 3

            StyledText {
                text: "Avaiable Networks: "
            }

            Repeater {
                model: Network.sortedWifiNetworks

                delegate: Item {
                    id: repeaterRoot
                    required property var modelData

                    implicitHeight: childrenRect.height
                    implicitWidth: childrenRect.width

                    ColumnLayout {
                        spacing: 2

                        Button {
                            visible: !!repeaterRoot.modelData?.name
                            margin: 5
                            verticalMargin: 2
                            text: {
                                const formatted = repeaterRoot.modelData?.name || "Unknown";
                                const signalStrength = Number(repeaterRoot.modelData?.signalStrength);
                                const networkC = Const.Network;

                                if (Number.isNaN(signalStrength) || !Number.isFinite(signalStrength) || signalStrength <= 0) {
                                    return networkC.noInternetIcon + " " + formatted;
                                }

                                for (const i of networkC.iconByStrength) {
                                    if (signalStrength <= i.strength)
                                        return i.icon + " " + formatted;
                                }
                            }

                            onLeftClicked: {
                                Network.connectToWifi(repeaterRoot.modelData);
                            }

                            onRightClicked: {
                                if (Network.focusedWifi !== repeaterRoot.modelData) {
                                    Network.focusedWifi = repeaterRoot.modelData;
                                    root.showFocusedDetail = true;
                                } else {
                                    root.showFocusedDetail = !root.showFocusedDetail;
                                }
                            }
                        }

                        ColumnLayout {
                            spacing: 2
                            visible: repeaterRoot.modelData == Network.focusedWifi

                            RowLayout {
                                Button {
                                    readonly property bool isConnecting: Network.getState(Network.connectingWifi) === "Connecting"
                                    visible: root.showFocusedDetail
                                    margin: 5
                                    verticalMargin: 2
                                    text: {
                                        if (isConnecting)
                                            return "Cancel";

                                        return "Connect";
                                    }
                                    onLeftClicked: {
                                        if (isConnecting)
                                            return Network.cancelConnection();

                                        return Network.connectToWifi(repeaterRoot.modelData);
                                    }
                                }

                                Button {
                                    visible: root.showFocusedDetail && repeaterRoot.modelData.known
                                    margin: 5
                                    verticalMargin: 2
                                    text: "Forget"
                                    onLeftClicked: {
                                        if (repeaterRoot.modelData.known)
                                            Network.forgetWifi(repeaterRoot.modelData);
                                    }
                                }
                            }

                            RoundedWidget {
                                color: Const.Colors.bg
                                visible: root.showFocusedDetail
                                child: ColumnLayout {
                                    StyledText {
                                        text: `Strength: ${Const.getPercent(repeaterRoot.modelData?.signalStrength || 0)}%`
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
}
