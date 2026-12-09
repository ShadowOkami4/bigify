import QtQuick
import Bigify

// Artwork card for albums, playlists, artists and tracks. Focus lifts the
// card (scale + ring) and pops a play badge; artists use the brand cookie.
Item {
    id: root
    property var item: ({})
    property real cardWidth: Theme.size.card
    property bool playing: item && item.uri && (item.uri === Backend.trackUri)
    signal activated()

    width: cardWidth
    height: art.height + Theme.space.l + titleText.height + Theme.space.xs + subtitleText.height
    activeFocusOnTab: true

    Accessible.role: Accessible.Button
    Accessible.name: (item.title || "") + (item.subtitle ? ", " + item.subtitle : "")

    readonly property bool isArtist: item.kind === "artist"

    Item {
        id: lift
        width: parent.width
        height: art.height
        scale: root.activeFocus ? Theme.focusScale : 1.0
        transformOrigin: Item.Bottom
        Behavior on scale { NumberAnimation { duration: Theme.motion.medium; easing.type: Easing.OutBack; easing.overshoot: Theme.motion.springOvershoot } }

        Artwork {
            id: art
            width: root.cardWidth
            height: width
            source: root.item.artworkUrl || ""
            kind: root.item.kind || "album"
            shape: root.isArtist ? "cookie12" : ""
            colorKey: root.item.uri || root.item.title || ""
            radius: Theme.shape.extraLarge
        }

        // Badge on the cover: a cookie with the equalizer while this item
        // plays; a play cookie that pops in when the card is focused. Built
        // only once needed (and kept while it fades out), so a grid of cards
        // costs no hidden shapes.
        Loader {
            id: badge
            active: root.playing || root.activeFocus || (badge.item !== null && badge.item.opacity > 0)
            anchors { right: art.right; bottom: art.bottom; margins: Theme.space.m }
            width: Theme.dp(64); height: width
            sourceComponent: Item {
                readonly property bool show: root.playing || root.activeFocus
                scale: show ? 1 : 0.4
                opacity: show ? 1 : 0
                Behavior on scale { NumberAnimation { duration: Theme.motion.medium; easing.type: Easing.OutBack; easing.overshoot: Theme.motion.springOvershoot } }
                Behavior on opacity { NumberAnimation { duration: Theme.motion.fade } }
                CookieShape {
                    anchors.fill: parent
                    shape: root.playing ? "cookie9" : "sunny"
                    colorA: Theme.primary
                    colorB: Theme.primaryContainer
                }
                Equalizer { visible: root.playing; anchors.centerIn: parent; color: Theme.primaryContent; size: Theme.dp(28) }
                Icon { visible: !root.playing; anchors.centerIn: parent; name: "play"; size: Theme.dp(28); color: Theme.primaryContent }
            }
        }

        FocusRing {
            anchors.fill: art
            shown: root.activeFocus
            radius: root.isArtist ? art.width / 2 : art.effectiveRadius
        }
    }

    Text {
        id: titleText
        anchors { top: lift.bottom; topMargin: Theme.space.l; left: parent.left; right: parent.right }
        horizontalAlignment: root.isArtist ? Text.AlignHCenter : Text.AlignLeft
        text: root.item.title || ""
        color: root.activeFocus ? Theme.primary : Theme.alpha(Theme.surfaceContent, 0.92)
        font.family: Theme.fontFamily
        font.pixelSize: Theme.type.titleSmall
        font.weight: root.activeFocus ? Font.Bold : Theme.weightTitle
        elide: Text.ElideRight
        maximumLineCount: 1
    }
    Text {
        id: subtitleText
        anchors { top: titleText.bottom; topMargin: Theme.space.xs; left: parent.left; right: parent.right }
        horizontalAlignment: titleText.horizontalAlignment
        text: root.item.subtitle || " "
        color: Theme.surfaceContentVariant
        font.family: Theme.fontFamily
        font.pixelSize: Theme.type.labelMedium
        elide: Text.ElideRight
        maximumLineCount: 1
    }

    Keys.onReturnPressed: root.activated()
    Keys.onEnterPressed: root.activated()

    MouseArea {
        anchors.fill: parent
        onClicked: { root.forceActiveFocus(); root.activated() }
    }
}
