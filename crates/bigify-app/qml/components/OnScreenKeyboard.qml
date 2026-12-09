import QtQuick
import Bigify

// D-pad friendly keyboard for search, on a 7-column grid. Letters are
// alphabetical (faster than QWERTY with a D-pad); digits sit apart in their
// own tone; Delete, Space and Clear are wide keys so they are easy to hit.
// Up/Down pick the key below/above by position, so navigation stays natural
// across the wide keys. Hardware keyboards and the Steam on-screen keyboard
// type straight into the field instead.
//
// Keys a press can't move within the keyboard (Left at a row start, Right at
// a row end, Up from the top row) are left unaccepted, so they reach the
// screen (results, rail) as before.
FocusScope {
    id: root
    signal typed(string text)
    signal backspace()
    signal cleared()

    readonly property int columns: 7
    readonly property int unit: Theme.dp(80)
    readonly property int gap: Theme.space.s
    readonly property int pad: Theme.space.l
    // Extra space between the letter block and the digit block.
    readonly property int blockGap: Theme.space.m

    function letters(s) { return s.split("").map(c => ({ ch: c, span: 1, kind: "letter" })) }
    function digits(s) { return s.split("").map(c => ({ ch: c, span: 1, kind: "digit" })) }
    readonly property var rows: [
        letters("abcdefg"),
        letters("hijklmn"),
        letters("opqrstu"),
        letters("vwxyz").concat([{ action: "backspace", icon: "backspace", label: qsTr("Delete"), span: 2, kind: "action" }]),
        digits("1234567"),
        digits("890").concat([{ action: "space", icon: "space", label: qsTr("Space"), span: 3, kind: "action" },
                             { action: "clear", icon: "clear", label: qsTr("Clear"), span: 1, kind: "action" }])
    ]
    readonly property int firstDigitRow: 4

    property int row: 0
    property int col: 0

    implicitWidth: unit * columns + gap * (columns - 1) + pad * 2
    implicitHeight: unit * rows.length + gap * (rows.length - 1) + blockGap + pad * 2

    function startOf(r, c) {
        let s = 0
        for (let i = 0; i < c; i++) s += rows[r][i].span
        return s
    }
    function keyX(r, c) { return startOf(r, c) * (unit + gap) }
    function keyY(r) { return r * (unit + gap) + (r >= firstDigitRow ? blockGap : 0) }
    function keyWidth(k) { return k.span * unit + (k.span - 1) * gap }

    // Column in row `r` whose key lies under the centre of the current key.
    function columnUnder(r) {
        const k = rows[row][col]
        const centre = startOf(row, col) + k.span / 2
        let at = 0
        for (let i = 0; i < rows[r].length; i++) {
            if (centre >= at && centre < at + rows[r][i].span) return i
            at += rows[r][i].span
        }
        return rows[r].length - 1
    }

    function press(k) {
        if (k.ch !== undefined) root.typed(k.ch)
        else if (k.action === "space") root.typed(" ")
        else if (k.action === "backspace") root.backspace()
        else if (k.action === "clear") root.cleared()
    }

    // Panel
    Rectangle {
        anchors.fill: parent
        radius: Theme.shape.extraLarge + Theme.dp(4)
        color: Theme.alpha(Theme.surfaceContainerLow, 0.72)
        border.width: Math.max(1, Theme.dp(1))
        border.color: Theme.alpha(Theme.surfaceContent, root.activeFocus ? 0.14 : 0.07)
    }

    FocusScope {
        id: keys
        x: root.pad
        y: root.pad
        width: root.width - root.pad * 2
        height: root.height - root.pad * 2
        focus: true

        Repeater {
            model: root.rows.length
            Repeater {
                id: rowRep
                required property int index
                readonly property int r: index
                model: root.rows[r]
                delegate: Item {
                    id: key
                    required property var modelData
                    required property int index
                    readonly property bool current: root.row === rowRep.r && root.col === index
                    readonly property bool lit: current && keys.activeFocus
                    readonly property bool wide: modelData.span > 1
                    x: root.keyX(rowRep.r, index)
                    y: root.keyY(rowRep.r)
                    width: root.keyWidth(modelData)
                    height: root.unit
                    z: lit ? 2 : 1
                    Accessible.role: Accessible.Button
                    Accessible.name: modelData.label || modelData.ch

                    // Resting face
                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.shape.large
                        opacity: key.lit ? 0 : 1
                        color: key.modelData.kind === "action" ? Theme.secondaryContainer
                             : key.modelData.kind === "digit" ? Theme.alpha(Theme.surfaceContent, 0.045)
                             : Theme.alpha(Theme.surfaceContent, 0.085)
                        Behavior on opacity { NumberAnimation { duration: Theme.motion.quick } }
                    }

                    // Focused face: a sunny cookie for single keys, a gradient
                    // pill for wide keys, popping slightly out of the grid.
                    Item {
                        anchors.fill: parent
                        opacity: key.lit ? 1 : 0
                        visible: opacity > 0
                        scale: key.lit ? 1.14 : 0.8
                        Behavior on opacity { NumberAnimation { duration: Theme.motion.quick } }
                        Behavior on scale { NumberAnimation { duration: Theme.motion.medium; easing.type: Easing.OutBack; easing.overshoot: Theme.motion.springOvershoot } }
                        CookieShape {
                            visible: !key.wide
                            anchors.centerIn: parent
                            width: parent.height; height: width
                            shape: "sunny"
                            colorA: Theme.primary
                            colorB: Theme.tertiary
                        }
                        Rectangle {
                            visible: key.wide
                            anchors.fill: parent
                            radius: height / 2
                            gradient: Gradient {
                                orientation: Gradient.Horizontal
                                GradientStop { position: 0; color: Theme.primary }
                                GradientStop { position: 1; color: Theme.tertiary }
                            }
                        }
                    }

                    Row {
                        anchors.centerIn: parent
                        spacing: Theme.space.s
                        scale: key.lit ? 1.14 : 1
                        Behavior on scale { NumberAnimation { duration: Theme.motion.medium; easing.type: Easing.OutBack; easing.overshoot: Theme.motion.springOvershoot } }
                        Icon {
                            visible: !!key.modelData.icon
                            anchors.verticalCenter: parent.verticalCenter
                            name: key.modelData.icon || ""
                            size: Theme.dp(32)
                            color: key.lit ? Theme.primaryContent : Theme.secondaryContainerContent
                        }
                        Text {
                            visible: text !== ""
                            anchors.verticalCenter: parent.verticalCenter
                            text: key.modelData.ch !== undefined ? key.modelData.ch.toUpperCase()
                                : (key.wide ? key.modelData.label : "")
                            color: key.lit ? Theme.primaryContent
                                 : key.modelData.kind === "action" ? Theme.secondaryContainerContent
                                 : key.modelData.kind === "digit" ? Theme.surfaceContentVariant
                                 : Theme.surfaceContent
                            font.family: Theme.fontFamily
                            font.pixelSize: key.wide ? Theme.type.labelLarge : Theme.type.titleLarge
                            font.weight: key.lit ? Font.ExtraBold : Font.Bold
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.row = rowRep.r
                            root.col = key.index
                            keys.forceActiveFocus()
                            root.press(key.modelData)
                        }
                    }
                }
            }
        }

        Keys.onPressed: event => {
            switch (event.key) {
            case Qt.Key_Left:
                if (root.col > 0) { root.col--; event.accepted = true }
                return
            case Qt.Key_Right:
                if (root.col < root.rows[root.row].length - 1) { root.col++; event.accepted = true }
                return
            case Qt.Key_Up:
                if (root.row > 0) { root.col = root.columnUnder(root.row - 1); root.row--; event.accepted = true }
                return
            case Qt.Key_Down:
                if (root.row < root.rows.length - 1) { root.col = root.columnUnder(root.row + 1); root.row++; event.accepted = true }
                return
            case Qt.Key_Return:
            case Qt.Key_Enter:
                root.press(root.rows[root.row][root.col])
                event.accepted = true
                return
            }
        }
    }
}
