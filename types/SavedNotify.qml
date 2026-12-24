import QtQuick

QtObject {
    property int id: 0
    property string body: ""
    property string summary: ""
    property string appName: ""
    property bool dismissed: false
    property bool read: false

    function setDismissed(value: bool): void {
        dismissed = Boolean(value);
    }

    function setRead(value: bool): void {
        read = Boolean(value);
    }
}