import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    id: root

    child: RowLayout {
        spacing: Const.System.spacing

        BatteryWidget {}

        NetworkWidget {}

        AudioWidget {}

        BrightnessWidget {}
    }
}
