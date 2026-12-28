pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import QtQuick.Layouts
import "../singletons/"
import "../components/"
import "../Constants.js" as Const

Item {
    id: root
    implicitHeight: childrenRect.height
    implicitWidth: Const.Tray.trayWidth

    readonly property QsMenuHandle menuHandle: Tray.currentTrayMenu

    Component {
        id: ico
        Image {
            asynchronous: true
            sourceSize.width: Const.Tray.iconSize
            sourceSize.height: Const.Tray.iconSize
        }
    }

    Component {
        id: ti

        Button {
            id: b
            required property QsMenuEntry modelData
            readonly property bool isChecked: b.modelData?.checkState === 2

            verticalMargin: 2
            blockInteract: b.isChecked

            content: RowLayout {
                Item {
                    visible: Boolean(b.modelData?.icon)

                    implicitHeight: Const.Tray.iconSize
                    implicitWidth: Const.Tray.iconSize

                    Component.onCompleted: {
                        if (b.modelData?.icon)
                            ico.createObject(this, {
                                source: b.modelData.icon
                            });
                    }
                }

                StyledText {
                    text: b.modelData?.text || ""
                    color: b.isChecked ? Const.Colors.green : Const.Colors.fg
                }
            }

            margin: (root.width - content.implicitWidth) / 2

            onLeftClicked: {
                b.modelData.triggered();
            }
        }
    }

    Component {
        id: sep
        Item {
            implicitHeight: 15
            implicitWidth: root.width

            Rectangle {
                x: parent.width / 2 - width / 2
                y: parent.height / 2 - height / 2
                implicitHeight: 2
                implicitWidth: root.width * 0.8
                color: Const.Colors.fg
                radius: 10
            }
        }
    }

    QsMenuOpener {
        id: mnopnr
        menu: root.menuHandle
    }

    ColumnLayout {
        spacing: 2
        width: root.width
        visible: root.menuHandle

        Repeater {
            model: mnopnr.children.values
            delegate: Item {
                id: rpt
                required property QsMenuEntry modelData

                implicitHeight: childrenRect.height
                implicitWidth: childrenRect.width

                children: {
                    if (rpt.modelData?.isSeparator) {
                        return [sep.createObject(rpt)];
                    }

                    if (MenuState.isFocused && rpt.modelData?.text)
                        return [ti.createObject(rpt, {
                                modelData: rpt.modelData
                            })];

                    return [];
                }
            }
        }
    }
}
