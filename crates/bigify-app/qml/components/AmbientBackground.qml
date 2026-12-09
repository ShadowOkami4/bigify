import QtQuick
import QtQuick.Shapes
import Bigify

// The app's backdrop: the scheme's surface with two large, soft glows, one in
// the primary container colour (top left) and one in the tertiary container
// colour (bottom right). They follow the scheme, so the whole app takes on the
// colours of the artwork that is playing. Plain gradient fills, no blur pass.
Item {
    id: root
    property real strength: 1.0

    Rectangle { anchors.fill: parent; color: Theme.surface }

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.GeometryRenderer
        ShapePath {
            strokeWidth: -1
            fillGradient: RadialGradient {
                centerX: root.width * 0.12; centerY: -root.height * 0.08
                centerRadius: Math.max(root.width, root.height) * 0.75
                focalX: centerX; focalY: centerY
                GradientStop { position: 0; color: Theme.alpha(Theme.primaryContainer, 0.55 * root.strength) }
                GradientStop { position: 0.55; color: Theme.alpha(Theme.primaryContainer, 0.12 * root.strength) }
                GradientStop { position: 1; color: "transparent" }
            }
            PathRectangle { width: root.width; height: root.height }
        }
        ShapePath {
            strokeWidth: -1
            fillGradient: RadialGradient {
                centerX: root.width * 1.02; centerY: root.height * 1.1
                centerRadius: Math.max(root.width, root.height) * 0.6
                focalX: centerX; focalY: centerY
                GradientStop { position: 0; color: Theme.alpha(Theme.tertiaryContainer, 0.42 * root.strength) }
                GradientStop { position: 0.6; color: Theme.alpha(Theme.tertiaryContainer, 0.08 * root.strength) }
                GradientStop { position: 1; color: "transparent" }
            }
            PathRectangle { width: root.width; height: root.height }
        }
    }
}
