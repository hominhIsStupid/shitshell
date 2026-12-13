pragma Singleton

import Quickshell
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    readonly property string time: Qt.formatDateTime(clock.date, Const?.Clock?.format || "hh:mm:ss ddd, d MMM")
}
