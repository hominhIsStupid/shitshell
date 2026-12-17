pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts

Singleton {
    id: root

    readonly property bool ready: Pipewire.ready
    readonly property PwNode defaultAudioSource: Pipewire.defaultAudioSource
    readonly property PwNode defaultAudioSink: Pipewire.defaultAudioSink

    onReadyChanged: {
        if (!root.ready) return
    
        console.log("Pipewire is ready")
        console.log(root.defaultAudioSink.name)
    }
}