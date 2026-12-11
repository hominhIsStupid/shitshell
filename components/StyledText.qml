import QtQuick
import "../Constants.js" as Const

Text {
    required default property string content

    text: content
    color: Const.Font.color 
    font.pointSize: Const.Font.size
    font.family: Const.Font.family
}