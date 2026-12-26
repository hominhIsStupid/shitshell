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
                const battery = Const.Battery;

                if (Battery.isCharging)
                    return battery.chargingIcon;

                for (const i of battery.iconByPercentage) {
                    if (Battery.percentage <= i.percent)
                        return i.icon;
                }
            }
        }

        StyledText {
            text: `${Battery.percentage * 100}%`.padEnd(4, " ")
        }
    }

    LazyLoader {
        id: menuBattery
        MenuBattery {}
    }

    onRightClicked: {
        menuBattery.active = true
        MenuState.toggleMenu(menuBattery.item, Window.window, root);
    }
}
