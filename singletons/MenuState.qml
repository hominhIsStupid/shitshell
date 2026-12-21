pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    default property Item menuContent: null
    property QtObject menuOwnerWindow: null

    function toggleMenu(menu: Item, ownerWindow): void {
        if (root.menuContent == menu) {
            root.menuContent = null;
            root.menuOwnerWindow = null;
        } else {
            root.menuContent = menu;
            root.menuOwnerWindow = ownerWindow;
        }
    }

    function cleared(){
        root.menuContent = null
        root.menuOwnerWindow = null
    }
}
