import "../components"
import "../singletons/"
import QtQuick

RoundedWidget {
	child: StyledText {
		text: Time.time
	}
}
