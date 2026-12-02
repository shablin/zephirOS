import QtQuick
import QtQuick.Window

Window {
	id: root
	visible: true
	visibility: Window.FullScreen
	color: "#070B14"
	title: "zepsh"

	Item {
		id: dashboard
		anchors.fill: parent
		opacity: 0.0

		Rectangle {
			anchors.fill: parent
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#0B162C" }
				GradientStop { position: 1.0; color: "#04070D" }
			}
		}

		Row {
			anchors.top: parent.top
			anchors.right: parent.right
			anchors.margins: 40
			spacing: 25

			Text {
				text: "Zephir OS v0.1.0 (Dev Build)"
				color: "#64B5F6"
				font.pixelSize: 18
				font.bold: true
			}
		}
	}
}
