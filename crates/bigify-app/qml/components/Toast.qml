import QtQuick
import Bigify

// Snackbar for transient feedback. Messages queue so none are lost; repeated
// identical messages collapse.
Item {
    id: root
    property var queue: []
    property string current: ""
    property string level: "info"

    anchors.horizontalCenter: parent.horizontalCenter
    width: Math.min(Theme.dp(1100), bubble.implicitWidth)
    height: bubble.height
    opacity: current !== "" ? 1 : 0
    visible: opacity > 0
    Behavior on opacity { NumberAnimation { duration: Theme.motion.fade } }

    function show(level, message) {
        if (message === current || queue.some(m => m.message === message)) return
        queue.push({ level: level, message: message })
        if (current === "") next()
    }
    function next() {
        const m = queue.shift()
        if (!m) { current = ""; return }
        level = m.level
        current = m.message
        timer.restart()
    }

    Timer {
        id: timer
        interval: root.level === "error" ? 5000 : 3000
        onTriggered: root.next()
    }

    Rectangle {
        id: bubble
        width: parent.width
        implicitWidth: row.implicitWidth + Theme.space.l + Theme.space.xxl
        height: Theme.dp(88)
        radius: height / 2
        color: Theme.surfaceContainerHighest
        border.width: Math.max(1, Theme.dp(1))
        border.color: Theme.alpha(Theme.surfaceContent, 0.14)
        Row {
            id: row
            anchors { left: parent.left; leftMargin: Theme.space.l; verticalCenter: parent.verticalCenter }
            spacing: Theme.space.l
            CookieShape {
                anchors.verticalCenter: parent.verticalCenter
                width: Theme.dp(56); height: width
                shape: root.level === "error" ? "sunny" : "cookie9"
                colorA: root.level === "error" ? Theme.error : Theme.primary
                colorB: root.level === "error" ? Theme.tertiary : Theme.tertiary
                Icon {
                    anchors.centerIn: parent
                    name: root.level === "error" ? "alert" : "check"
                    color: root.level === "error" ? Theme.errorContent : Theme.primaryContent
                    size: Theme.dp(28)
                }
            }
            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: root.current
                color: Theme.surfaceContent
                font.family: Theme.fontFamily
                font.pixelSize: Theme.type.titleSmall
                font.weight: Font.Medium
                elide: Text.ElideRight
                width: Math.min(implicitWidth, Theme.dp(950))
            }
        }
    }
    Accessible.role: Accessible.AlertMessage
    Accessible.name: current
}
