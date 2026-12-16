pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    default property Item menuContent: null

    function toggleMenu(menu: Item): void {
        if (root.menuContent == menu) {
            root.menuContent = null;
        } else {
            root.menuContent = menu;
        }
    }
}
