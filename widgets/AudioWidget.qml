import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

Button {
    id: root
    color: Const.Colors.bgStorm
    hoverColor: Const.Colors.bgStormHover
    content: RowLayout {
        spacing: 2

        StyledText {
            text: {
                const audioC = Const.Audio;

                if (!Audio.ready)
                    return audioC.offIcon;

                if (Audio.sinkAudioMuted)
                    return audioC.muteIcon;

                const volume = Number(Audio.sinkAudioVolume);

                for (const i of audioC.iconByVolume) {
                    if (volume <= i.volume)
                        return i.icon;
                }
            }
        }

        StyledText {
            text: `${Const.getPercent(Audio.sinkAudioVolume)}%`.padEnd(4, " ")
        }
    }

    onWheel: wheel => {
        const sign = wheel.angleDelta.y / Math.abs(wheel.angleDelta.y);
        Audio.setVolume(Audio.sinkAudioVolume + Const.Audio.volumeIncreasePerScrool * sign);
        console.log(Audio.sinkAudioVolume);
    }

    onLeftClicked: {
        Audio.toggleMute();
    }

    LazyLoader {
        id: menuAudio
        MenuAudio {}
    }

    onRightClicked: {
        menuAudio.active = true;
        MenuState.toggleMenu(menuAudio.item, Window.window, root);
    }
}
