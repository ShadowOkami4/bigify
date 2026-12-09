import QtQuick
import Bigify

// "[glyph] label" hint that follows the input device in use: controller
// button glyphs (Steam Deck / Xbox / PlayStation / Nintendo labels) after
// controller input, key caps after keyboard or mouse input.
//
// Actions: select, back, playPause, more, lyrics, prevNext, volume,
// nowPlaying, upNext, seek.
Row {
    id: root
    property string action: ""
    property string label: ""
    property color textColor: Theme.alpha(Theme.surfaceContent, 0.86)

    readonly property bool gamepad: Backend.inputMode === "gamepad"
    readonly property string family: Backend.controllerFamily

    spacing: Theme.space.m
    Accessible.role: Accessible.StaticText
    Accessible.name: label

    // Face buttons by position: [south, east, west, north].
    readonly property var faces: ({
        deck: ["A", "B", "X", "Y"],
        xbox: ["A", "B", "X", "Y"],
        playstation: ["✕", "○", "□", "△"],
        nintendo: ["B", "A", "Y", "X"]
    })[family] || ["A", "B", "X", "Y"]

    readonly property var shoulders: ({
        deck: ["L1", "R1", "L2", "R2"],
        xbox: ["LB", "RB", "LT", "RT"],
        playstation: ["L1", "R1", "L2", "R2"],
        nintendo: ["L", "R", "ZL", "ZR"]
    })[family] || ["LB", "RB", "LT", "RT"]

    // Each glyph: { text } or { icon }, `round` for single face buttons.
    readonly property var glyphs: {
        if (gamepad) {
            switch (action) {
            case "select": return [{ text: faces[0], round: true }]
            case "back": return [{ text: faces[1], round: true }]
            case "playPause": return [{ text: faces[2], round: true }]
            case "more": return [{ text: faces[3], round: true }]
            case "lyrics": return [{ text: faces[3], round: true }]
            case "results": return [{ text: faces[3], round: true }]
            case "prevNext": return [{ text: shoulders[0] }, { text: shoulders[1] }]
            case "skip10": return [{ text: shoulders[2] }, { text: shoulders[3] }]
            case "volume": return [{ text: "Vol" }]
            case "nowPlaying": return family === "nintendo" ? [{ text: "+", round: true }]
                                    : family === "playstation" ? [{ text: "OPTIONS" }] : [{ icon: "btnMenu", round: true }]
            case "upNext": return family === "nintendo" ? [{ text: "−", round: true }]
                                : family === "playstation" ? [{ text: "CREATE" }] : [{ icon: "btnView", round: true }]
            case "seek": return [{ icon: "back", round: true }, { icon: "forward", round: true }]
            }
        } else {
            switch (action) {
            case "select": return [{ text: "Enter" }]
            case "back": return [{ text: "Esc" }]
            case "playPause": return [{ text: "Ctrl" }, { text: "P" }]
            case "more": return [{ text: "Q", round: true }]
            case "lyrics": return [{ text: "L", round: true }]
            case "results": return [{ text: "Tab" }]
            case "prevNext": return [{ text: "Ctrl" }, { icon: "back", round: true }, { icon: "forward", round: true }]
            case "skip10": return [{ text: "Ctrl" }, { text: "Shift" }, { icon: "back", round: true }, { icon: "forward", round: true }]
            case "volume": return [{ text: "Ctrl" }, { icon: "up", round: true }, { icon: "down", round: true }]
            case "nowPlaying": return [{ text: "F2" }]
            case "upNext": return [{ text: "F3" }]
            case "seek": return [{ icon: "back", round: true }, { icon: "forward", round: true }]
            }
        }
        return []
    }

    readonly property int capHeight: Theme.dp(38)

    Row {
        spacing: Theme.space.xs
        anchors.verticalCenter: parent.verticalCenter
        Repeater {
            model: root.glyphs
            // Controller buttons: solid light discs/pills, like the printed
            // buttons on the pad. Keyboard keys: keycaps with a bottom edge.
            Item {
                id: cap
                required property var modelData
                readonly property bool disc: root.gamepad
                height: root.capHeight
                width: modelData.round ? height : Math.max(height, capText.implicitWidth + Theme.space.l * 1.4)

                Rectangle {
                    // Keycap edge
                    visible: !cap.disc
                    anchors.fill: parent
                    radius: cap.modelData.round ? height / 2 : Theme.shape.small + Theme.dp(2)
                    color: Theme.alpha(Theme.surfaceContent, 0.22)
                }
                Rectangle {
                    anchors { fill: parent; bottomMargin: cap.disc ? 0 : Theme.dp(3) }
                    radius: cap.modelData.round || cap.disc ? height / 2 : Theme.shape.small + Theme.dp(2)
                    color: cap.disc ? Theme.alpha(Theme.surfaceContent, 0.92) : Theme.surfaceContainerHighest
                    border.width: cap.disc ? 0 : Math.max(1, Theme.dp(1))
                    border.color: Theme.alpha(Theme.surfaceContent, 0.16)
                    Text {
                        id: capText
                        visible: !cap.modelData.icon
                        anchors.centerIn: parent
                        text: cap.modelData.text || ""
                        color: cap.disc ? Theme.surface : Theme.surfaceContent
                        font.family: Theme.fontFamily
                        font.pixelSize: text.length > 2 ? Theme.dp(16) : Theme.dp(20)
                        font.weight: Font.ExtraBold
                    }
                    Icon {
                        visible: !!cap.modelData.icon
                        anchors.centerIn: parent
                        name: cap.modelData.icon || ""
                        size: Theme.dp(22)
                        weight: 2.8
                        color: cap.disc ? Theme.surface : Theme.surfaceContent
                    }
                }
            }
        }
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.label !== ""
        text: root.label
        color: root.textColor
        font.family: Theme.fontFamily
        font.pixelSize: Theme.type.labelMedium
        font.weight: Font.Medium
    }
}
