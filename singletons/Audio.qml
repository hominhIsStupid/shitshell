pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    id: root

    readonly property bool ready: Pipewire.ready
    readonly property PwNode defaultAudioSink: Pipewire.defaultAudioSink

    readonly property PwNodeAudio sinkAudio: root.defaultAudioSink?.audio || null
    readonly property real sinkAudioVolume: Number(root.sinkAudio?.volume)
    readonly property bool sinkAudioMuted: !!root.sinkAudio?.muted

    property bool extraEnabled: false
    property real volumeLimit: 1

    readonly property list<PwNode> useableNodes: Pipewire.nodes.values.filter(n => {
        return (n.isSink && n.audio && !n.isStream);
    })

    PwObjectTracker {
        objects: [root.defaultAudioSink]
    }

    function toggleMute() {
        Pipewire.defaultAudioSink.audio.muted = !root.sinkAudioMuted;
    }

    function setVolume(volume: real): void {
        Pipewire.defaultAudioSink.audio.volume = Math.max(Math.min(volume, root.volumeLimit), 0);
    }

    function setAudioSink(sink: PwNode): void {
        Pipewire.preferredDefaultAudioSink = sink;
    }

    function toggleExtra() {
        root.extraEnabled = !root.extraEnabled;
    }

    onExtraEnabledChanged: {
        root.volumeLimit = root.extraEnabled ? 1.5 : 1;
        root.setVolume(Math.max(Math.min(root.sinkAudioVolume, root.volumeLimit), 0));
    }

    onDefaultAudioSinkChanged: {
        console.log(root.defaultAudioSink.description);
    }
}
