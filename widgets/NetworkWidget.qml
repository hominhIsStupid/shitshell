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
    margin: 2
    content: RowLayout {
        spacing: 1

        StyledText {
            text: {
                const wifi = Network.connectedWifi;

                if (!Network.wifiEnabled) {
                    return Const.Network.wifiOffIcon;
                }

                if (!wifi)
                    return Const.Network.noInternetIcon;

                const signalStrength = Number(wifi?.signalStrength);

                if (Number.isNaN(signalStrength) || !Number.isFinite(signalStrength) || signalStrength <= 0)
                    return Const.Network.noInternetIcon;

                return Const.getIconFromValue(signalStrength, Const.Network.iconList);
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
