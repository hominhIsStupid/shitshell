import QtQuick
import "../singletons/"
import "../components"

RoundedWidget {
    child: StyledText {
        text: Time.time
    }
}
