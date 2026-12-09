import QtQuick
import Bigify

// The signature control. Material 3 Expressive shape morph in the brand's
// language: a circle while paused; while playing, a slowly turning cookie in
// the primary → tertiary gradient. The icon reflects *confirmed* state; an
// unconfirmed request shows the loading indicator around it.
IconButton {
    id: root
    property bool playing: false
    property bool pendingRequest: false
    // Turning while playing redraws every frame; only the big Now Playing
    // button does it, smaller copies stay still.
    property bool spin: true

    size: Theme.size.playButton
    variant: "filled"
    icon: playing ? "pause" : "play"
    busy: pendingRequest
    accessibleName: playing ? qsTr("Pause") : qsTr("Play")

    cornerRadius: size / 2
    brandShape: playing ? "cookie9" : ""
    brandSpin: playing && spin
}
