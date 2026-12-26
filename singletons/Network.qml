pragma Singleton

import Quickshell
import Quickshell.Networking
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    readonly property list<NetworkDevice> networkingDevices: Networking.devices.values
    readonly property bool wifiEnabled: Networking.wifiEnabled

    readonly property WifiDevice wifiDevice: root.networkingDevices.find(d => d.type === DeviceType.Wifi) || null
    readonly property bool scannerEnabled: !!root.wifiDevice?.scannerEnabled
    readonly property list<WifiNetwork> wifiNetworks: {
        const nets = [];

        if (root.wifiDevice?.networks) {
            for (const wn of root.wifiDevice.networks.values) {
                if (wn)
                    nets.push(wn);
            }
        }

        return nets;
    }
    readonly property list<WifiNetwork> sortedWifiNetworks: {
        const wns = [];
        if (root.wifiNetworks) {
            for (const wn of root.wifiNetworks) {
                if (wn)
                    wns.push(wn);
            }

            wns.sort((a, b) => (b.signalStrength - a.signalStrength));

            if (root.connectingWifi) {
                wns.sort((a, b) => {
                    if (a === root.connectingWifi)
                        return -1;
                    return 0;
                });
            }
        }

        return wns;
    }

    readonly property WifiNetwork connectedWifi: root.wifiNetworks.find(n => n.connected) || null

    property WifiNetwork focusedWifi: null
    property WifiNetwork connectingWifi: null
    property bool connectingRequirePassword: false

    Component.onCompleted: {
        Networking.checkConnectivity();
    }

    onConnectedWifiChanged: {
        if (root.connectingWifi === root.connectedWifi) {
            root.connectingWifi = null;
            root.connectingRequirePassword = false;
        }
    }

    function toggleWifiEnable(): void {
        Networking.wifiEnabled = !Networking.wifiEnabled;
    }

    function toggleWifiScanner(): void {
        root.wifiDevice.scannerEnabled = !root.wifiDevice.scannerEnabled;
    }

    function getSecurityType(sec: WifiSecurityType): string {
        return WifiSecurityType.toString(sec);
    }

    function forgetWifi(wifi: WifiNetwork): void {
        wifi.forget();
    }

    function disconnect(wifi: WifiNetwork): void {
        wifi.disconnect();
    }

    function connectToWifi(wifi: WifiNetwork): void {
        root.connectingWifi = wifi;
        root.connectingWifi.connect();
    }

    function connectWithPassword(wifi: WifiNetwork, password: string): void {
        if (root.connectingRequirePassword) {
            wifi.connectWithPsk(password);
        }
    }

    function cancelConnection(): void {
        try {
            root.connectingWifi.disconnect();
        } catch (err) {
            console.warn(err);
        }
        root.connectingWifi = null;
        root.connectingRequirePassword = false;
    }

    function getState(wifi: WifiNetwork): string {
        if (wifi?.state) {
            return ConnectionState.toString(wifi.state);
        } else
            return "Unknown";
    }

    Connections {
        target: root.connectingWifi

        function onConnectionFailed(reason: string): void {
            console.log(ConnectionFailReason.toString(reason));
            if (ConnectionFailReason.toString(reason) === ConnectionFailReason.toString(ConnectionFailReason.NoSecrets)) {
                root.connectingRequirePassword = true;
            }
        }
    }
}
