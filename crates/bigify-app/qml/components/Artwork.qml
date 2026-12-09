import QtQuick
import QtQuick.Shapes
import Bigify

// Artwork clipped to a rounded rectangle, a circle or a brand shape.
//
// The image is drawn straight into the clip path (ShapePath.fillItem), so a
// grid of covers costs no offscreen layers or shader passes per card. Keep
// Shape.CurveRenderer on these shapes: with the default geometry renderer a
// fillItem path with a transparent fillColor draws nothing (Qt 6.8). Without
// an image it shows a colourful brand tile: a gradient picked from the item
// (so neighbouring placeholders differ) with the item's kind glyph on it.
Item {
    id: root
    property string source: ""
    property string kind: "album"
    // Seeds the placeholder colours; usually the item's URI or title.
    property string colorKey: ""
    property real radius: Theme.shape.large
    property bool circular: false
    // "" = rounded rectangle; otherwise a Shapes.qml name (e.g. "cookie12").
    property string shape: ""
    // Decode at display size (×2 headroom) to bound memory on big libraries.
    property int decodeSize: Math.max(width, 64) * 2

    readonly property bool ready: image.status === Image.Ready
    readonly property real effectiveRadius: circular ? width / 2 : radius
    readonly property var pair: Theme.placeholderFor(colorKey || kind)

    // ---- Placeholder -----------------------------------------------------
    Item {
        anchors.fill: parent
        opacity: root.ready ? 0 : 1
        visible: opacity > 0
        Behavior on opacity { NumberAnimation { duration: Theme.motion.fade } }

        Loader {
            active: root.shape !== ""
            anchors.fill: parent
            sourceComponent: CookieShape {
                shape: root.shape || "cookie12"
                colorA: root.pair[0]
                colorB: root.pair[1]
            }
        }
        Rectangle {
            visible: root.shape === ""
            anchors.fill: parent
            radius: root.effectiveRadius
            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0; color: Qt.lighter(root.pair[0], 1.05) }
                GradientStop { position: 1; color: root.pair[1] }
            }
            // Light spot top-left, the badge recipe of the brand kit.
            Rectangle {
                anchors.fill: parent
                radius: parent.radius
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 0.16) }
                    GradientStop { position: 0.6; color: "transparent" }
                }
            }
        }
        Icon {
            anchors.centerIn: parent
            size: Math.min(parent.width, parent.height) * 0.38
            color: "white"
            opacity: 0.92
            name: ({ "artist": "artist", "playlist": "playlist", "track": "nowPlaying",
                     "episode": "nowPlaying", "collection": "heart" })[root.kind] || "album"
        }
    }

    // ---- Image -------------------------------------------------------------
    Image {
        id: image
        anchors.fill: parent
        source: root.source
        sourceSize.width: root.decodeSize
        sourceSize.height: root.decodeSize
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        cache: true
        visible: false
    }

    Shape {
        id: clip
        anchors.fill: parent
        visible: root.ready
        opacity: root.ready ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: Theme.motion.fadeLong } }
        preferredRendererType: Shape.CurveRenderer

        // Rounded rectangle / circle in item coordinates. fillItem maps the
        // texture at its decoded pixel size (decodeSize, ×2 for sharpness),
        // so scale it to the item.
        ShapePath {
            strokeWidth: -1
            fillItem: root.shape === "" ? image : null
            fillColor: "transparent"
            fillTransform: PlanarTransform.fromScale(root.width / Math.max(1, image.implicitWidth),
                                                     root.height / Math.max(1, image.implicitHeight))
            PathRectangle {
                width: root.shape === "" ? clip.width : 0
                height: root.shape === "" ? clip.height : 0
                radius: root.effectiveRadius
            }
        }
    }

    // Brand shape: authored on the 100 grid, so the texture is scaled from its
    // decoded size onto the grid before the whole shape is scaled up to the
    // item size.
    Shape {
        visible: root.ready && root.shape !== ""
        width: 100
        height: 100
        scale: root.width / 100
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeWidth: -1
            fillItem: root.shape !== "" ? image : null
            fillColor: "transparent"
            fillTransform: PlanarTransform.fromScale(100 / Math.max(1, image.implicitWidth), 100 / Math.max(1, image.implicitHeight))
            PathSvg { path: root.shape !== "" ? Shapes.path(root.shape) : "M0 0 Z" }
        }
    }
}
