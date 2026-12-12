pragma Singleton

import Quickshell
import Quickshell.Services.UPower
import QtQuick
import "../Constants.js" as Const

Singleton {
    id: root

    readonly property UPowerDevice displayDevice: UPower.displayDevice

    readonly property string type: UPowerDeviceType.toString(root.displayDevice.type)
    readonly property real percentage: root.displayDevice.percentage
    readonly property real healthPercentage: root.displayDevice.healthPercentage
    readonly property string state: UPowerDeviceState.toString(root.displayDevice.state)
    readonly property real changeRate: root.displayDevice.changeRate

    readonly property int profile: PowerProfiles.profile
    readonly property string degradationReason: PerformanceDegradationReason.toString(PowerProfiles.degradationReason)
    readonly property bool hasPerformanceProfile: PowerProfiles.hasPerformanceProfile
    readonly property string currentProfile: PowerProfile.toString(root.profile)

    function setPowerProfile(pp: PowerProfile) {
        PowerProfiles.profile = pp;
    }

    readonly property bool isCharging: root.displayDevice.state === UPowerDeviceState.Charging
}
