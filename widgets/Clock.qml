import "../components"
import "../singletons/"
import QtQuick

RoundedWidget {
	child: StyledText {
		text: String(Time.time)
	}
}
