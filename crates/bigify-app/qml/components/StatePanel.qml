import QtQuick
import Bigify

// Shared loading / empty / error presentation. `kind` follows the backend's
// error kinds: retry is only offered when retrying can help.
FocusScope {
    id: root
    property string state_: "loading"   // "loading", "empty", "error"
    property string title: ""
    property string message: ""
    property string errorKind: ""
    property string icon: ""
    signal retry()

    readonly property bool retryable: state_ === "error"
        && ["network", "rateLimited", "internal", "notReady"].indexOf(errorKind) >= 0

    implicitHeight: column.implicitHeight
    implicitWidth: column.implicitWidth

    Column {
        id: column
        anchors.centerIn: parent
        spacing: Theme.space.xl
        width: Math.min(Theme.dp(900), root.width)

        LoadingIndicator {
            visible: root.state_ === "loading"
            running: visible
            size: Theme.dp(72)
            anchors.horizontalCenter: parent.horizontalCenter
        }
        CookieShape {
            visible: root.state_ !== "loading"
            width: Theme.dp(150); height: width
            anchors.horizontalCenter: parent.horizontalCenter
            shape: root.state_ === "error" ? "sunny" : "cookie12"
            highlight: false
            colorA: root.state_ === "error" ? Theme.alpha(Theme.error, 0.30) : Theme.alpha(Theme.primary, 0.26)
            colorB: root.state_ === "error" ? Theme.alpha(Theme.error, 0.12) : Theme.alpha(Theme.tertiary, 0.14)
            Icon {
                anchors.centerIn: parent
                name: root.icon || (root.state_ === "error" ? "alert" : "info")
                size: Theme.dp(64)
                color: root.state_ === "error" ? Theme.error : Theme.primary
            }
        }
        Text {
            width: parent.width
            visible: text !== ""
            text: root.title
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: Theme.surfaceContent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.type.headlineSmall
            font.weight: Theme.weightDisplay
        }
        Text {
            width: parent.width
            visible: text !== ""
            text: root.message
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: Theme.surfaceContentVariant
            font.family: Theme.fontFamily
            font.pixelSize: Theme.type.bodyLarge
        }
        PillButton {
            id: setupButton
            visible: root.state_ === "error" && root.errorKind === "rateLimited"
                     && JSON.parse(Backend.libraryAccess).status !== "connected"
            focus: visible
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("Set up library access")
            icon: "library"
            onClicked: Backend.startLibrarySetup()
            KeyNavigation.down: retryButton
        }
        PillButton {
            id: retryButton
            visible: root.retryable
            focus: !setupButton.visible
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("Try again")
            icon: "repeat"
            variant: "tonal"
            onClicked: root.retry()
        }
    }
}
