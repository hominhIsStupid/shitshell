pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick
import "../Constants.js" as Const
import "../singletons/"

LazyLoader {
    id: root
    required property PanelWindow panel
    required property Item content

    active: MenuState.menuContent && MenuState.menuOwnerWindow === root.panel.contentItem.Window.window

    PopupWindow {
        id: popup

        anchor.window: root.panel
        anchor.rect.x: {
            if (MenuState.caller && MenuState.menuOwnerWindow) {
                const pos = MenuState.caller.mapToItem(MenuState.menuOwnerWindow.contentItem, 0, 0);
                if (!Number.isNaN(pos.x) && Number.isFinite(pos.x) && Number(pos.x) >= 0) {
                    return pos.x - popup.width / 2;
                }
            }
            return root.panel.width / 2 - popup.width / 2;
        }
        anchor.rect.y: root.panel.height
        visible: root.content
        color: "transparent"
        implicitWidth: rec.width || 500
        implicitHeight: rec.height || 300

        HyprlandFocusGrab {
            id: grab
            active: root.content
            windows: [popup]
        }

        Connections {
            target: grab

            function onCleared() {
                MenuState.cleared();
            }
        }

        Rectangle {
            id: rec
            radius: Const.Menu.radius
            color: Const.Menu.color
            border.color: Const.Menu.borderColor
            border.width: Const.Menu.borderWidth
            children: [root.content]

            MarginWrapperManager {
                margin: Const.Menu.margin
                child: root.content
            }
        }

        Component.onCompleted: {
            MenuState.isFocused = true
        }
    }
}
