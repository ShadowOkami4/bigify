import QtQuick
import Bigify

// Persistent playback bar shown outside Now Playing. Focusable as a whole:
// A opens Now Playing, X toggles play/pause (handled globally).
Item {
    id: root
    signal openNowPlaying()

    height: Theme.size.miniPlayer
    activeFocusOnTab: true
    Accessible.role: Accessible.Button
    Accessible.name: qsTr("Now playing: %1 by %2").arg(Backend.trackTitle).arg(Backend.trackArtists)

    // Tinted bar: the container colour, washed with the scheme's primary
    // container from the artwork side, and a hairline edge.
    Rectangle {
        id: bg
        anchors.fill: parent
        radius: Theme.shape.extraExtraLarge
        color: Theme.surfaceContainerHigh
        border.width: root.activeFocus ? 0 : Math.max(1, Theme.dp(1))
        border.color: Theme.alpha(Theme.surfaceContent, 0.10)
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Theme.alpha(Theme.primaryContainer, 0.75) }
                GradientStop { position: 0.55; color: Theme.alpha(Theme.primaryContainer, 0.0) }
            }
        }
        FocusRing { shown: root.activeFocus; radius: bg.radius }
    }

    PositionClock { id: clock; active: root.visible }

    Artwork {
        id: art
        anchors { left: parent.left; leftMargin: Theme.space.l; verticalCenter: parent.verticalCenter }
        width: root.height - Theme.space.l * 2
        height: width
        radius: Theme.shape.extraLarge
        source: Backend.artworkUrl
        kind: "track"
        colorKey: Backend.trackUri
    }

    Column {
        anchors {
            left: art.right; leftMargin: Theme.space.xl
            right: controls.left; rightMargin: Theme.space.xxl
            verticalCenter: parent.verticalCenter
        }
        spacing: Theme.space.xs
        Text {
            width: parent.width
            text: Backend.trackTitle || (Backend.playbackStatus === "loading" ? qsTr("Loading…") : "")
            color: Theme.surfaceContent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.type.titleMedium
            font.weight: Theme.weightTitle
            elide: Text.ElideRight
        }
        Text {
            width: parent.width
            text: Backend.trackArtists
            color: Theme.surfaceContentVariant
            font.family: Theme.fontFamily
            font.pixelSize: Theme.type.labelLarge
            elide: Text.ElideRight
        }
        // Linear progress (confirmed position, extrapolated while playing).
        // Hidden when the engine reported no duration.
        Row {
            visible: Backend.durationMs > 0
            width: parent.width
            spacing: Theme.space.m
            topPadding: Theme.space.xs
            Text {
                id: elapsed
                anchors.verticalCenter: parent.verticalCenter
                text: clock.format(clock.position)
                color: Theme.surfaceContentVariant
                font.family: Theme.fontFamily
                font.pixelSize: Theme.type.labelSmall
                font.features: { "tnum": 1 }
            }
            Rectangle {
                id: track
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width - elapsed.width - total.width - parent.spacing * 2
                height: Theme.dp(8)
                radius: height / 2
                color: Theme.alpha(Theme.surfaceContent, 0.16)
                Rectangle {
                    height: parent.height
                    radius: parent.radius
                    width: Math.max(height, parent.width * clock.fraction)
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0; color: Theme.primary }
                        GradientStop { position: 1; color: Theme.tertiary }
                    }
                }
            }
            Text {
                id: total
                anchors.verticalCenter: parent.verticalCenter
                text: clock.format(Backend.durationMs)
                color: Theme.surfaceContentVariant
                font.family: Theme.fontFamily
                font.pixelSize: Theme.type.labelSmall
                font.features: { "tnum": 1 }
            }
        }
    }

    Row {
        id: controls
        anchors { right: parent.right; rightMargin: Theme.space.xxl; verticalCenter: parent.verticalCenter }
        spacing: Theme.space.l
        PlayPauseButton {
            anchors.verticalCenter: parent.verticalCenter
            size: Theme.dp(76)
            activeFocusOnTab: false
            playing: Backend.isPlaying
            spin: false
            pendingRequest: /\b(play|pause|load|next|previous)\b/.test(Backend.pending)
            onClicked: Backend.togglePlay()
        }
        Row {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.activeFocus
            spacing: Theme.space.l
            ButtonHint { action: "select"; label: qsTr("Open") }
            ButtonHint { action: "playPause"; label: qsTr("Play/Pause") }
        }
    }

    Keys.onReturnPressed: root.openNowPlaying()
    Keys.onEnterPressed: root.openNowPlaying()
    MouseArea { anchors.fill: parent; onClicked: root.openNowPlaying() }
}
