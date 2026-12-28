pragma Singleton
import Quickshell
import Quickshell.Services.SystemTray
import QtQuick

Singleton {
    id: root

    readonly property list<SystemTrayItem> trayItem: SystemTray.items.values

    property QsMenuHandle currentTrayMenu: null
}