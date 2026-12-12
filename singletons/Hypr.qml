pragma Singleton

import Quickshell
import Quickshell.Hyprland
import QtQuick

Singleton {
    id: root

    property var hyprlandWorkspaces: Hyprland.workspaces.values
    default property var workspaces: []
    property var workspaceIds: []

    Component.onCompleted: {
        root.getWorkspaces();

        Hyprland.rawEvent.connect(event => {
            const name = event?.name;
            const data = event?.data;

            root.getWorkspaces();
        });
    }

    function getWorkspaces(): void {
        const hyprWorkspaces = Array(root.hyprlandWorkspaces)[0];
        let wss = [];

        if (!hyprWorkspaces) {
            return;
        }

        root.workspaces = [];

        for (const ws of hyprWorkspaces) {
            wss.push({
                id: ws?.id,
                focused: ws?.focused,
                monitor: ws?.monitor?.id
            });

            root.workspaceIds.push(ws.id);
        }

        root.workspaces = wss;
    }

    function focusWorkspace(id: int): void {
        console.log(`Focusing ${id}`)
        if (!root.workspaceIds.includes(id))
            return;

        Hyprland.dispatch(`hl.dsp.focus({ workspace = ${id} })`);
    }
}
