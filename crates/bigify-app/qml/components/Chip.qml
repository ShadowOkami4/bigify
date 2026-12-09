import QtQuick
import Bigify

// Filter chip used for category navigation (e.g. Library sections).
Item {
    id: root
    property string text: ""
    property string icon: ""
    property bool selected: false
    signal clicked()

    implicitHeight: Theme.dp(64)
    implicitWidth: row.implicitWidth + Theme.space.xxl * 2
    activeFocusOnTab: true
    Accessible.role: Accessible.RadioButton
    Accessible.name: text
    Accessible.checked: selected

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: height / 2
        color: root.selected ? "transparent" : Theme.alpha(Theme.surfaceContent, 0.06)
        border.width: root.selected ? 0 : Math.max(1, Theme.dp(1))
        border.color: Theme.alpha(Theme.surfaceContent, 0.12)
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            opacity: root.selected ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Theme.motion.fade } }
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: Theme.primary }
                GradientStop { position: 1; color: Theme.tertiary }
            }
        }
        scale: root.activeFocus ? Theme.focusScale : 1
        Behavior on scale { NumberAnimation { duration: Theme.motion.quick } }
        Behavior on color { ColorAnimation { duration: Theme.motion.fade } }

        Row {
            id: row
            anchors.centerIn: parent
            spacing: Theme.space.s
            Icon {
                visible: root.selected || root.icon !== ""
                name: root.selected ? "check" : root.icon
                size: Theme.dp(26)
                color: root.selected ? Theme.primaryContent : Theme.surfaceContentVariant
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                text: root.text
                anchors.verticalCenter: parent.verticalCenter
                color: root.selected ? Theme.primaryContent : Theme.surfaceContent
                font.family: Theme.fontFamily
                font.pixelSize: Theme.type.labelLarge
                font.weight: root.selected ? Font.ExtraBold : Font.DemiBold
            }
        }
        FocusRing { shown: root.activeFocus; radius: bg.radius }
    }

    Keys.onReturnPressed: root.clicked()
    Keys.onEnterPressed: root.clicked()
    MouseArea { anchors.fill: parent; onClicked: { root.forceActiveFocus(); root.clicked() } }
}
