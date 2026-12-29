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
    margin: 2
    content: RowLayout {
        spacing: 1

        StyledText {
            text: {
                if (!Audio.ready)
                    return Const.Audio.offIcon;

                if (Audio.sinkAudioMuted)
                    return Const.Audio.muteIcon;

                return Const.getIconFromValue(Number(Audio.sinkAudioVolume), Const.Audio.iconList);
            }
        }

        StyledText {
            text: `${Const.getPercent(Audio.sinkAudioVolume)}%`.padEnd(4, " ")
        }
    }

    onWheel: wheel => {
        const sign = wheel.angleDelta.y / Math.abs(wheel.angleDelta.y);
        Audio.setVolume(Audio.sinkAudioVolume + Const.Audio.volumeIncreasePerScrool * sign);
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
