import QtQuick

QtObject {
    property int id: 0
    property string body: ""
    property string summary: ""
    property string appName: ""
    property bool dismissed: false
    property int recieveTime: 0

    function setDismissed(value: bool): void {
        dismissed = Boolean(value)
    }
}