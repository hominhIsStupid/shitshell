pragma Singleton

import Quickshell
import Quickshell.Hyprland
import QtQuick

Singleton {
    id: root

    readonly property list<HyprlandWorkspace> hyprlandWorkspaces: Hyprland.workspaces.values
    default property var workspaces: []

    function getWorkspaces(): void {
        let wss = [];

        if (!root.hyprlandWorkspaces)
            return;

        for (const ws of root.hyprlandWorkspaces) {
            wss.push({
                id: ws?.id,
                focused: ws?.focused,
                monitor: ws?.monitor?.id
            });
        }

        root.workspaces = wss;
    }

    function focusWorkspace(id: int): void {
        if (root.workspaces.find(w => w.id === id))
            Hyprland.dispatch(`hl.dsp.focus({ workspace = ${id} })`);
    }

    Component.onCompleted: {
        root.getWorkspaces();
    }

    Connections {
        target: Hyprland

        function onRawEvent(event: HyprlandEvent): void {
            const name = event?.name;
            const data = event?.data;

            root.getWorkspaces();
        }
    }

    onHyprlandWorkspacesChanged: {
        root.getWorkspaces();
    }
}
