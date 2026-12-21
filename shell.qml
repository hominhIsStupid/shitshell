import Quickshell
import QtQuick
import "main/"

ShellRoot {
    Variants {
        model: Quickshell.screens

        delegate: Bar {
            required property var modelData

            screen: modelData
        }
    }
}
