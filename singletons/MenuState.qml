pragma Singleton

import Quickshell
import QtQuick

Singleton {
	id: root

	default property Item menuContent: null
	property var menuOwnerWindow: null
	property Item caller: null
	property bool isFocused: false

	function cleared() {
		try {
			root.menuContent.destroy();
		} catch (error) {
			console.warn(error);
		}

		root.menuContent = null;
		root.menuOwnerWindow = null;
		root.caller = null;
		root.isFocused = false;
	}

	function createMenuContent(url: string, caller: Item, ownerWindow: var): void {
		if (!url || !caller || !ownerWindow) {
			return console.log(`url: ${!!url} | caller: ${!!caller} | ownerWindow: ${!!ownerWindow}`);
		}
		const component = Qt.createComponent(url);
		if (component.status === Component.Ready) {
			if (!component)
				return console.log("No components");
			const obj = component.createObject(caller);
			root.menuContent = obj;
			root.menuOwnerWindow = ownerWindow;
			root.caller = caller;
		} else if (component.status === Component.Error) {
			return console.log(`Failed to create component ${url}`);
		}
	}
}
