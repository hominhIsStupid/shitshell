import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../menus/"
import "../components/"
import "../Constants.js" as Const

RoundedWidget {
    id: root

    Item {
        visible: false

        MenuBattery {
            id: menuBattery
        }
        MenuNetwork {
            id: menuNetwork
        }
        MenuAudio {
            id: menuAudio
        }
    }

    child: RowLayout {
        spacing: Const.System.spacing

        Button {
            color: Const.Colors.bgStorm
            hoverColor: Const.Colors.bgStormHover
            content: RowLayout {
                spacing: 2

                StyledText {
                    text: {
                        const battery = Const.System.Battery;

                        if (Battery.isCharging)
                            return battery.chargingIcon;

                        for (const i of battery.iconByPercentage) {
                            if (Battery.percentage <= i.percent)
                                return i.icon;
                        }
                    }
                }

                StyledText {
                    text: `${Battery.percentage * 100}%`
                }
            }

            onRightClicked: {
                MenuState.toggleMenu(menuBattery);
            }
        }

        Button {
            color: Const.Colors.bgStorm
            hoverColor: Const.Colors.bgStormHover
            text: {
                const networkC = Const.System.Network;
                const wifi = Network.connectedWifi;

                if (!Network.wifiEnabled || !wifi) {
                    return networkC.wifiOffIcon;
                }

                const signalStrength = Number(wifi?.signalStrength);

                if (isNaN(signalStrength) || signalStrength <= 0) {
                    return networkC.noInternetIcon;
                }

                for (const i of networkC.iconByStrength) {
                    if (signalStrength <= i.strength)
                        return i.icon;
                }
            }

            onLeftClicked: {
                Network.toggleWifiEnable();
            }

            onRightClicked: {
                MenuState.toggleMenu(menuNetwork);
            }
        }

        Button {
            color: Const.Colors.bgStorm
            hoverColor: Const.Colors.bgStormHover
            content: RowLayout {
                spacing: 2

                StyledText {
                    text: {
                        const audioC = Const.System.Audio;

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
                    text: `${Const.roundToDecimal(Audio.sinkAudioVolume * 100, 0)}%`
                }
            }

            onWheel: wheel => {
                const sign = wheel.angleDelta.y / Math.abs(wheel.angleDelta.y);
                Audio.setVolume(Audio.sinkAudioVolume + Const.System.Audio.volumeIncreasePerScrool * sign);
            }

            onLeftClicked: {
                Audio.toggleMute();
            }

            onRightClicked: {
                MenuState.menuContent = menuAudio
            }
        }
    }
}
