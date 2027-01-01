pragma Singleton

import Quickshell
import Quickshell.Hyprland
import QtQuick

Singleton {
	id: root

	readonly property list<HyprlandWorkspace> hyprlandWorkspaces: Hyprland.workspaces.values
}
