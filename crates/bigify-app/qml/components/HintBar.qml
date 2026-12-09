import QtQuick
import Bigify

// The button legend: a floating dock with the actions available right now,
// shown as controller glyphs or keyboard keys (ButtonHint follows the input
// device). `hints` is a list of { action, label }.
Item {
    id: root
    property var hints: []

    implicitWidth: dock.width
    implicitHeight: dock.height

    Rectangle {
        id: dock
        width: row.implicitWidth + Theme.space.xxl * 2
        height: Theme.dp(64)
        radius: height / 2
        color: Theme.alpha(Theme.surfaceContainerHigh, 0.88)
        border.width: Math.max(1, Theme.dp(1))
        border.color: Theme.alpha(Theme.surfaceContent, 0.10)

        Row {
            id: row
            anchors.centerIn: parent
            spacing: Theme.space.xl
            Repeater {
                model: root.hints
                Row {
                    required property var modelData
                    required property int index
                    spacing: Theme.space.xl
                    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
                    Rectangle {
                        visible: parent.index > 0
                        anchors.verticalCenter: parent.verticalCenter
                        width: Theme.dp(6); height: width; radius: width / 2
                        color: Theme.alpha(Theme.surfaceContent, 0.25)
                    }
                    ButtonHint {
                        anchors.verticalCenter: parent.verticalCenter
                        action: parent.modelData.action
                        label: parent.modelData.label
                    }
                }
            }
        }
    }
}
