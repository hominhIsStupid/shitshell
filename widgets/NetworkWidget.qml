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

                if (!Network.wifiEnabled || !wifi) {
                    return networkC.wifiOffIcon;
                }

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

        StyledText {
            text: `${Network.connectedWifi.signalStrength * 100}%`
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
