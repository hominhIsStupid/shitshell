import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

Button {
    id: root
    color: Const.Colors.bgStorm
    hoverColor: Const.Colors.bgStormHover
    content: RowLayout {
        spacing: 2

        StyledText {
            text: {
                const networkC = Const.Network;
                const wifi = Network.connectedWifi;

                if (!Network.wifiEnabled) {
                    return networkC.wifiOffIcon;
                }

                if (!wifi)
                    return networkC.noInternetIcon;

                const signalStrength = Number(wifi?.signalStrength);

                if (Number.isNaN(signalStrength) || !Number.isFinite(signalStrength) || signalStrength <= 0) {
                    return networkC.noInternetIcon;
                }

                for (const i of networkC.iconByStrength) {
                    if (signalStrength <= i.strength)
                        return i.icon;
                }
            }
        }

        StyledText {
            text: {
                if (!Network.wifiEnabled)
                    return "NaN ";
                return `${Const.getPercent(Network.connectedWifi?.signalStrength || 0)}%`.padEnd(4, " ");
            }
        }
    }

    onLeftClicked: {
        Network.toggleWifiEnable();
    }

    LazyLoader {
        id: menuNetwork
        MenuNetwork {}
    }

    onRightClicked: {
        menuNetwork.active = true;
        MenuState.toggleMenu(menuNetwork.item, Window.window, root);
    }
}
