pragma Singleton

import Quickshell
import Quickshell.Services.UPower
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    readonly property UPowerDevice targetBattery: {
        for (const b of UPower.devices.values) {
            if (b.model === "Primary") {
                return b;
            }
        }
        return UPower.displayDevice;
    }

    readonly property string type: UPowerDeviceType.toString(root.targetBattery.type)
    readonly property real percentage: root.targetBattery.percentage
    readonly property bool healthSupported: root.targetBattery.healthSupported
    readonly property real healthPercentage: root.targetBattery.healthSupported ? root.targetBattery.healthPercentage : -1
    readonly property string state: UPowerDeviceState.toString(root.targetBattery.state)
    readonly property real changeRate: root.targetBattery.changeRate
    readonly property real timeToEmpty: root.targetBattery.timeToEmpty
    readonly property real timeToFull: root.targetBattery.timeToFull

    readonly property int profile: PowerProfiles.profile
    readonly property string degradationReason: PerformanceDegradationReason.toString(PowerProfiles.degradationReason)
    readonly property bool hasPerformanceProfile: PowerProfiles.hasPerformanceProfile
    readonly property string currentProfile: PowerProfile.toString(root.profile)

    function cycleProfiles(): void {
        switch (root.currentProfile) {
        case "PowerSaver":
            PowerProfiles.profile = PowerProfile.Balanced;
            return;
        case "Balanced":
            if (root.hasPerformanceProfile) {
                PowerProfiles.profile = PowerProfile.Performance;
            } else {
                PowerProfiles.profile = PowerProfile.PowerSaver;
            }
            return;
        case "Performance":
            PowerProfiles.profile = PowerProfile.PowerSaver;
            return;
        default:
            PowerProfiles.profile = PowerProfile.Balanced;
        }
    }

    property bool isInhibitorAvailable: false

    Process {
        command: ["sh", "-c", "command -v systemd-inhibit"]
        running: true

        onExited: (exitCode, exitStatus) => {
            if (exitCode === 0) {
                root.isInhibitorAvailable = true
            }
        }
    }

    Process {
        id: idleInhibitor
        command: ["systemd-inhibit", "--what=idle:sleep", "--who=quickshell", "--why=Shitshell's Idle Inhibitor enabled", "--mode=block", "sleep", "infinity"]
    }

    readonly property bool isInhibitorRunning: idleInhibitor.running

    function toggleInhibitor() {
        idleInhibitor.running = !idleInhibitor.running;
    }
}
