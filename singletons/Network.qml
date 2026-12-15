pragma Singleton

import Quickshell
import Quickshell.Networking
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    readonly property list<NetworkDevice> networkingDevices: Networking.devices.values

    readonly property WifiDevice wifiDevice: root.networkingDevices.find(d => d.type === DeviceType.Wifi)
    readonly property bool scannerEnabled: root.wifiDevice.scannerEnabled
    readonly property list<WifiNetwork> wifiNetworks: root.wifiDevice.networks.values
    readonly property list<WifiNetwork> sortedWifiNetworks: {
        const wns = [];
        for (const wn of root.wifiNetworks) {
            wns.push(wn);
        }

        wns.sort((a, b) => (b.signalStrength - a.signalStrength));

        return wns;
    }

    readonly property WifiNetwork connectedWifi: root.wifiNetworks.find(n => n.connected)

    property WifiNetwork focusedWifi: null

    Component.onCompleted: {
        Networking.checkConnectivity();
    }

    function toggleWifiScanner() {
        root.wifiDevice.scannerEnabled = !root.wifiDevice.scannerEnabled;
    }

    function getWifiNetworkProps(network: WifiNetwork): var {
        if (!network)
            return undefined;

        return {
            signalStrength: network?.signalStrength,
            security: network?.security,
            known: network?.known,
            name: network?.name,
            nmSettings: network?.nmSettings,
            state: network?.state,
            stateChanging: network?.stateChanging,
            connected: network?.connected,
            functions: {
                connect: function (): void {
                    network?.connect();
                },
                connectWithPsk: function (psk: string): void {
                    network?.connectWithPsk(psk);
                },
                connectWithSettings: function (settings: NMSettings): void {
                    network?.connectWithSettings(settings);
                },
                disconnect: function (): void {
                    network?.disconnect();
                },
                forget: function (): void {
                    network?.forget();
                }
            },
            signals: {
                connectionFailed: function (callback) {
                    network?.connectionFailed.connect(reason => callback(reason));
                }
            }
        };
    }

    function getSecurityType(sec: WifiSecurityType): string {
        return WifiSecurityType.toString(sec);
    }

    function forgetWifi(wifi: WifiNetwork): void {
        wifi.forget();
    }

    function connectToKnownWifi(wifi: WifiNetwork): void {
        if (wifi.known) {
            wifi.connect();
        }
    }
}
