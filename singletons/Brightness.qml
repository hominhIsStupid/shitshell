pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    property bool isBrightnessAvailable: false
    property int currentPoint
    property int maxPoint
    readonly property real currentPercent: root.currentPoint / root.maxPoint

    Process {
        command: ["sh", "-c", "command -v brightnessctl"]
        running: true

        onExited: (exitCode, exitStatus) => {
            if (exitCode === 0) {
                root.isBrightnessAvailable = true;
            }
        }
    }

    Component {
        id: getter
        Process {
            id: getterProcess
            signal result(data: string)

            stdout: StdioCollector {
                onStreamFinished: getterProcess.result(text)
            }
        }
    }

    function getMaxBrightness() {
        const resultMax = getter.createObject(root, {
            command: ["brightnessctl", "m"],
            running: true
        });

        resultMax.result.connect(data => {
            root.maxPoint = Number(data);
            resultMax.destroy();
        });
    }

    function getCurrentBrightness() {
        const resultCurrent = getter.createObject(root, {
            command: ["brightnessctl", "g"],
            running: true
        });

        resultCurrent.result.connect(data => {
            root.currentPoint = Number(data);
            resultCurrent.destroy();
        });
    }

    onIsBrightnessAvailableChanged: {
        if (root.isBrightnessAvailable) root.getMaxBrightness()
    }

    Timer {
        interval: Const.Brightness.updateRate
        repeat: true
        running: root.isBrightnessAvailable
        onTriggered: {
            root.getCurrentBrightness();
        }
    }
}
