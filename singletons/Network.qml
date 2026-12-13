pragma Singleton

import Quickshell
import Quickshell.Networking
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    // Really fucking unnessessary get functions? Count me in pls

    function getNetworkingProps(): var {
        if (!Networking)
            return {};

        return {
            canCheckConnectivity: Networking?.canCheckConnectivity,
            wifiHardwareEnabled: Networking?.wifiHardwareEnabled,
            connectivity: Networking?.connectivity,
            wifiEnabled: Networking?.wifiEnabled,
            connectivityCheckEnabled: Networking?.connectivityCheckEnabled,
            backend: Networking?.backend,
            functions: {
                checkConnectivity: Networking?.checkConnectivity()
            }
        };
    }

    function getNetworkingDevices(): var {
        if (!Networking)
            return undefined;

        let devices = [];
        for (const device of Networking.devices.values) {
            const type = DeviceType.toString(device?.type);
            if (["Wired", "Wifi"].includes(type)) {
                devices.push(device);
            }
        }
        return devices;

        // return Networking?.devices?.values.filter(d => {
        //     return (DeviceType.toString(d?.type) == DeviceType.toString(DeviceType.Wired) || d?.type == DeviceType.Wifi);
        // });
    }

    // Wired
    function getWiredDevice(devices: list<NetworkDevice>): WiredDevice {
        if (!devices || Array.isArray(devices))
            return undefined;

        return devices.find(d => {
            return d?.type === DeviceType.Wired;
        });
    }

    function getWiredDeviceProps(device: WiredDevice): var {
        if (!device)
            return undefined;

        return {
            linkSpeed: device?.linkSpeed,
            hasLink: device?.hasLink,
            network: device?.network,
            autoconnect: device?.autoconnect,
            address: device?.address,
            name: device?.name,
            state: device?.state,
            connected: device?.connected,
            functions: {
                disconnect: function (): void {
                    device?.disconnect();
                }
            }
        };
    }

    function getWiredNetworkProps(network: Network): var {
        if (!network)
            return undefined;

        return {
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
                connectionFailed: network?.connectionFailed.connect()
            }
        };
    }

    // Wifi
    function getWifiDevice(devices: list<NetworkDevice>): WifiDevice {
        if (!devices || Array.isArray(devices))
            return undefined;

        return devices.find(d => {
            return d?.type === DeviceType.Wifi;
        });
    }

    function getWifiDeviceProps(device: WifiDevice): var {
        if (!device)
            return undefined;

        return {
            mode: device?.mode,
            scannerEnabled: device?.scannerEnabled,
            autoconnect: device?.autoconnect,
            address: device?.address,
            name: device?.name,
            state: device?.state,
            connected: device?.connected,
            functions: {
                disconnect: function (): void {
                    device?.disconnect();
                }
            }
        };
    }

    function getWifiDeviceNetworks(device: WifiDevice): var {
        if (!device)
            return undefined;
        return device?.networks?.values;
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

    function getConnectedWifiProps() {
        // const return const return const return

        const networkingProps = root.getNetworkingProps();
        if (!networkingProps || !networkingProps?.wifiEnabled)
            return undefined;

        const networkingDevices = root.getNetworkingDevices();
        if (!networkingDevices)
            return undefined;

        const wifiDevice = root.getWifiDevice(networkingDevices);
        if (!wifiDevice)
            return undefined;

        const wifiDeviceProps = root.getWifiDeviceProps(wifiDevice);
        if (!wifiDeviceProps || !wifiDeviceProps?.connected)
            return undefined;

        const wifiNetworks = root.getWifiDeviceNetworks(wifiDevice);
        if (!wifiNetworks)
            return undefined;

        for (const network of wifiNetworks) {
            const props = root.getWifiNetworkProps(network);

            if (props?.connected) {
                return props;
            }
        }
    }
}
