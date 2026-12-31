pragma Singleton

import Quickshell

Singleton {
	property string command: "/usr/bin/start-hyprland"

	// box borders
	property string borderColor:    "#7777ee"
	property int    borderRadius:   10
	property int    borderWidth:    2
	property string borderErrColor: "#ee7777"

	// box size and placement
	property int boxSpacing: 10
	property int boxHeight:  50
	property int boxWidth:   200

	// text and background color
	property string boxBackgroundColor:  "#000000"
	property string rootBackgroundColor: "#111122"
	property string foregroundColor:     "#ffffff"
	property string placeholderColor:    "#444444"

	// font family and size
	property string fontFamily:    "Iosevka Nerd Font"
	property int    fontPixelSize: 24
}
