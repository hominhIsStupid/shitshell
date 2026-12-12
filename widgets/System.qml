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

        
    }
}
