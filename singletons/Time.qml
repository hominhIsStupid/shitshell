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

    readonly property string time: {
        const date = clock?.date;
        if (!date) return "No time";
        const format = Const?.Clock?.format || "hh:mm:ss ddd, d MMM";
        return Qt.formatDateTime(date, format) || "Invalid format";
    }
}
