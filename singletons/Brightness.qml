pragma Singleton
import "../Constants.js" as Const
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
	id: root

	property bool isBrightnessAvailable: false
	property int currentPoint
	property int maxPoint
	readonly property real currentPercent: root.currentPoint / root.maxPoint

	function getMaxBrightness() {
		const resultMax = getter.createObject(root, {
			"command": ["brightnessctl", "m"],
			"running": true
		});
		resultMax.result.connect(data => {
			root.maxPoint = Number(data);
			resultMax.destroy();
		});
	}

	function getCurrentBrightness() {
		const resultCurrent = getter.createObject(root, {
			"command": ["brightnessctl", "g"],
			"running": true
		});
		resultCurrent.result.connect(data => {
			root.currentPoint = Number(data);
			resultCurrent.destroy();
		});
	}

	function setBrightness(value) {
		const compSetter = setter.createObject(root, {
			"running": true,
			"command": ["brightnessctl", "s", String(value)]
		});
		compSetter.result.connect(success => {
			if (!success)
				console.warn("Invalid brightness value");

			compSetter.destroy();
		});
	}

	onIsBrightnessAvailableChanged: {
		if (root.isBrightnessAvailable)
			root.getMaxBrightness();
	}

	Process {
		command: ["sh", "-c", "command -v brightnessctl"]
		running: true

		onExited: (exitCode, exitStatus) => {
			if (exitCode === 0)
				root.isBrightnessAvailable = true;
		}
	}

	Component {
		id: getter

		Process {
			id: getterProcess

			signal result(string data)

			stdout: StdioCollector {
				onStreamFinished: getterProcess.result(text)
			}
		}
	}

	Component {
		id: setter

		Process {
			id: setterProcess

			signal result(bool success)

			stderr: StdioCollector {
				onStreamFinished: {
					setterProcess.result(!(text.includes("invalid") || text.includes("Invalid")));
				}
			}
		}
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
