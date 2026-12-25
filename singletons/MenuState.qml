pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    default property Item menuContent: null
    property QtObject menuOwnerWindow: null
    property Item caller: null

    function toggleMenu(menu: Item, ownerWindow, caller: Item): void {
        if (root.menuContent == menu) {
            root.menuContent = null;
            root.menuOwnerWindow = null;
            root.caller = null
        } else {
            root.menuContent = menu;
            root.menuOwnerWindow = ownerWindow;
            root.caller = caller
        }
    }

    function cleared(){
        root.menuContent = null
        root.menuOwnerWindow = null
        root.caller = null
    }
}
