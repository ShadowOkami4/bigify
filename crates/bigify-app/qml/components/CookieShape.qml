import QtQuick
import QtQuick.Shapes
import Bigify

// A brand shape (Shapes.qml) filled with the kit's badge recipe: a 150°
// linear gradient plus a soft light spot top-left. `spinning` turns it slowly,
// the Expressive "alive" cue used while music plays.
Item {
    id: root
    property string shape: "cookie12"
    property color colorA: Theme.brand.violet
    property color colorB: Theme.brand.deep
    property bool highlight: true
    property bool spinning: false
    // One turn takes this long; slow enough to read as calm, not busy.
    property int turnDuration: 24000

    implicitWidth: Theme.dp(64)
    implicitHeight: implicitWidth

    Item {
        id: spinner
        anchors.fill: parent

        RotationAnimator on rotation {
            from: 0; to: 360
            duration: root.turnDuration
            loops: Animation.Infinite
            running: root.spinning && !Theme.reducedMotion && root.visible
        }

        Shape {
            width: 100
            height: 100
            scale: Math.min(root.width, root.height) / 100
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                strokeWidth: -1
                // 150° in CSS terms on the 100 grid: from top-left-ish to bottom-right-ish.
                fillGradient: LinearGradient {
                    x1: 15.85; y1: -9.15; x2: 84.15; y2: 109.15
                    GradientStop { position: 0; color: root.colorA }
                    GradientStop { position: 1; color: root.colorB }
                }
                PathSvg { path: Shapes.path(root.shape) }
            }
            ShapePath {
                strokeWidth: -1
                fillGradient: RadialGradient {
                    centerX: 30; centerY: 24; centerRadius: root.highlight ? 57.9 : 0.01
                    focalX: 30; focalY: 24
                    GradientStop { position: 0; color: Qt.rgba(1, 1, 1, root.highlight ? 0.26 : 0) }
                    GradientStop { position: 1; color: "transparent" }
                }
                PathSvg { path: Shapes.path(root.shape) }
            }
        }
    }
}
