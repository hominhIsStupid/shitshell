import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    id: root
    readonly property var settings: Const.Audio

    implicitHeight: childrenRect.height
    implicitWidth: childrenRect.width

    ColumnLayout {
        RowLayout {

            Item {
                implicitHeight: childrenRect.height
                implicitWidth: 32

                StyledText {
                    text: `${Const.getPercent(Audio.sinkAudioVolume)}%`
                }
            }

            Item {
                implicitHeight: childrenRect.height + 2
                implicitWidth: childrenRect.width + scroolknob.width

                Rectangle {
                    id: scroolbase
                    implicitWidth: 200
                    implicitHeight: 5
                    radius: 5
                    color: Const.Colors.fgDark

                    property real basePercent: Const.clamp(Audio.sinkAudioVolume, 0, 1)
                    property real extraPercent: Audio.extraEnabled ? (Audio.sinkAudioVolume - 1) / (Audio.volumeLimit - 1) : 0
                    property real baseLength: scroolbase.implicitWidth / Audio.volumeLimit
                    property real extraLength: scroolbase.implicitWidth - scroolbase.baseLength

                    Rectangle {
                        // base volume
                        implicitHeight: scroolbase.height
                        implicitWidth: scroolbase.basePercent * scroolbase.baseLength
                        radius: scroolbase.radius
                        color: Audio.sinkAudioMuted ? root.settings.mutedScroolbarColor : root.settings.volumeScroolbarColor
                    }

                    Rectangle {
                        // extra volume
                        visible: Audio.extraEnabled
                        x: scroolbase.baseLength
                        implicitHeight: scroolbase.height
                        implicitWidth: scroolbase.extraPercent * scroolbase.extraLength
                        radius: scroolbase.radius
                        color: root.settings.extraScroolbarColor
                    }

                    Rectangle {
                        id: scroolknob
                        x: (Audio.sinkAudioVolume / Audio.volumeLimit) * scroolbase.width - scroolknob.width / 2
                        y: -scroolbase.height / 2
                        implicitHeight: scroolbase.height * 2
                        implicitWidth: scroolbase.height * 2
                        radius: scroolbase.height
                    }

                    MouseArea {
                        id: scroolma
                        implicitHeight: scroolbase.height + 5
                        implicitWidth: scroolbase.width
                        y: -scroolma.height / 2
                        acceptedButtons: Qt.LeftButton

                        onPressed: mouse => {
                            const percent = Const.clamp(mouse.x / scroolbase.width, 0, 1) * Audio.volumeLimit;
                            Audio.setVolume(percent);
                        }

                        onPositionChanged: mouse => {
                            const percent = Const.clamp(mouse.x / scroolbase.width, 0, 1) * Audio.volumeLimit;
                            Audio.setVolume(percent);
                        }

                        onWheel: wheel => {
                            const sign = wheel.angleDelta.y / Math.abs(wheel.angleDelta.y);
                            Audio.setVolume(Audio.sinkAudioVolume + Const.Audio.volumeIncreasePerScrool * sign);
                        }
                    }
                }
            }
        }

        RowLayout {
            spacing: 2

            StyledText {
                text: "Mute:"
            }

            Button {
                text: Audio.sinkAudioMuted ? "On" : "Off"
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Audio.toggleMute();
                }
            }
        }

        RowLayout {
            spacing: 2

            StyledText {
                text: "Extra Volume:"
            }

            Button {
                text: Audio.extraEnabled ? "On" : "Off"
                margin: 5
                verticalMargin: 2
                onLeftClicked: {
                    Audio.toggleExtra();
                }
            }
        }

        ColumnLayout {
            visible: Audio.useableNodes && Audio.useableNodes.length > 0

            StyledText {
                text: "Audio output:"
            }

            Repeater {
                model: Audio.useableNodes

                delegate: Button {
                    id: repeater
                    required property var modelData
                    readonly property bool isDefault: repeater.modelData === Audio.defaultAudioSink

                    margin: 5
                    verticalMargin: 2
                    hoverColor: repeater.isDefault ? Const.Colors.bg : Const.Colors.bgHover
                    blockInteract: repeater.isDefault

                    content: StyledText {
                        text: Const.wrapWord(repeater.modelData.description, 31)
                        color: repeater.isDefault ? Const.Colors.green : Const.Colors.fg
                    }

                    onLeftClicked: {
                        Audio.setAudioSink(repeater.modelData);
                    }
                }
            }
        }
    }
}
