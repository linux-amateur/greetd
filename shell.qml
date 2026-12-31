import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Greetd

FloatingWindow {
	color: Config.rootBackgroundColor

	Connections {
		target: Greetd

		function onError(error) {
			pbox.border.color = Config.borderErrColor
			Greetd.cancelSession()
		}

		function onAuthFailure(message) {
			pbox.border.color = Config.borderErrColor
			Greetd.cancelSession()
		}

		function onAuthMessage(message, error, responseRequired, echoResponse) {
			if (responseRequired) Greetd.respond(password.text)
		}

		function onReadyToLaunch() {
			Greetd.launch([Config.command])
			Hyprland.dispatch("hl.dsp.exit()")
		}
	}

	ColumnLayout {
		anchors.centerIn: parent
		spacing: Config.boxSpacing

		Rectangle {
			border { color: Config.borderColor; width: Config.borderWidth }
			color: Config.boxBackgroundColor
			height: Config.boxHeight
			radius: Config.borderRadius
			width: Config.boxWidth

			TextInput {
				id: username

				anchors.fill: parent
				color: Config.foregroundColor
				focus: true
				font { family: Config.fontFamily; pixelSize: Config.fontPixelSize }
				horizontalAlignment: TextInput.AlignHCenter
				onAccepted: password.forceActiveFocus()
				verticalAlignment: TextInput.AlignVCenter

				Text {
					anchors.centerIn: parent
					color: Config.placeholderColor
					font { family: Config.fontFamily; pixelSize: Config.fontPixelSize }
					text: "username"
					visible: parent.text.length == 0
				}
			}
		}

		Rectangle {
			id: pbox

			border { color: Config.borderColor; width: Config.borderWidth }
			color: Config.boxBackgroundColor
			height: Config.boxHeight
			radius: Config.borderRadius
			width: Config.boxWidth

			TextInput {
				id: password

				anchors.fill: parent
				color: Config.foregroundColor
				echoMode: TextInput.Password
				font { family: Config.fontFamily; pixelSize: Config.fontPixelSize }
				horizontalAlignment: TextInput.AlignHCenter
				onAccepted: Greetd.createSession(username.text)
				onTextEdited: parent.border.color = Config.borderColor
				passwordCharacter: "*"
				verticalAlignment: TextInput.AlignVCenter

				Text {
					anchors.centerIn: parent
					color: Config.placeholderColor
					font { family: Config.fontFamily; pixelSize: Config.fontPixelSize }
					text: "password"
					visible: parent.text.length == 0
				}
			}
		}
	}
}
