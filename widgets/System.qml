import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    id: root

    child: RowLayout {
        spacing: Const.System.spacing

        RowLayout {
            spacing: 2
            StyledText {
                text: {
                    const battery = Const.System.Battery;

                    if (Battery.isCharging)
                        return battery.chargingIcon;

                    for (const i of battery.iconByPercentage) {
                        if (Battery.percentage <= i.percent)
                            return i.icon;
                    }
                }
            }

            StyledText {
                text: `${Battery.percentage * 100}%`
            }
        }

        StyledText {
            text: {
                const wifi = Network.getConnectedWifiProps();
                const signalStrength = Number(wifi?.signalStrength);
                const networkC = Const.System.Network;

                if (isNaN(signalStrength) || signalStrength <= 0) {
                    return networkC.noInternetIcon;
                }

                for (const i of networkC.iconByStrength) {
                    if (signalStrength <= i.strength)
                        return i.icon;
                }
            }
        }
    }
}
