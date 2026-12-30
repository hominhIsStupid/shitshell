import QtQuick
//@ pragma UseQApplication
import Quickshell
import "main/"

ShellRoot {
	Variants {
		model: Quickshell.screens

		delegate: Item {
			id: d

			required property var modelData

			Bar {
				screen: d.modelData
			}

			NotifyBar {
				screen: d.modelData
			}
		}
	}
}
