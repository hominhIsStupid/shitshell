pragma ComponentBehavior: Bound
import Quickshell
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

        ColumnLayout {
            spacing: 0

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
                }
            }
        }

        RowLayout {
            StyledText {
                text: "Scanner"
            }

            Button {
                text: `${Network.scannerEnabled ? "On" : "Off"}`
                onClick: function () {
                    Network.toggleWifiScanner();
                }
            }
        }

        ColumnLayout {
            spacing: 10

            StyledText {
                text: "Avaiable Networks:"
            }

            Repeater {
                model: Network.sortedWifiNetworks

                delegate: Item {
                    id: repeaterRoot
                    required property var modelData
                    property var props: Network.getWifiNetworkProps(repeaterRoot.modelData)

                    implicitHeight: childrenRect.height
                    implicitWidth: childrenRect.width

                    ColumnLayout {
                        spacing: 1

                        RowLayout {
                            Button {
                                visible: repeaterRoot.modelData != Network.connectedWifi && repeaterRoot.modelData.name
                                text: {
                                    const formatted = repeaterRoot.modelData.name;
                                    const signalStrength = Number(repeaterRoot.props.signalStrength);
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
                                text: "Connect"
                                onClick: function () {
                                    Network.connectToKnownWifi(repeaterRoot.modelData);
                                }
                            }
                        }

                        RoundedWidget {
                            color: Const.Colors.bg
                            visible: root.showFocusedDetail && repeaterRoot.modelData == Network.focusedWifi
                            child: ColumnLayout {
                                StyledText {
                                    text: `Strength: ${repeaterRoot.props.signalStrength}`
                                }

                                StyledText {
                                    text: `Known: ${repeaterRoot.props.known}`
                                }

                                StyledText {
                                    text: `Security: ${Network.getSecurityType(repeaterRoot.props.security)}`
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
