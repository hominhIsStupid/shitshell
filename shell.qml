//@ pragma UseQApplication
import Quickshell
import QtQuick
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
