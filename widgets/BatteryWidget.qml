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
                if (Battery.isCharging)
                    return Const.Battery.chargingIcon;

                return Const.getIconFromValue(Battery.percentage, Const.Battery.iconList);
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

    onLeftClicked: {
        menuBattery.active = true;
        MenuState.toggleMenu(menuBattery.item, Window.window, root);
    }
}
