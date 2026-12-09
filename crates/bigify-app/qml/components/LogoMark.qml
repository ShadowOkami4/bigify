import QtQuick
import QtQuick.Shapes
import Bigify

// The Bigify app icon, drawn natively so it stays crisp at any scale. It is the
// "stack" variant from the Okami brand kit (ProjectSO27_v2:
// branding/icons/bigify-icon.html; the rendered PNGs are in
// packaging/linux/icons/): the purple M3 cookie with the kit's notes glyph,
// pink and deep-purple layers peeking out behind it. Brand colors are fixed on
// purpose: the logo does not follow artwork-derived theming.
Item {
    id: root
    property real size: Theme.dp(64)
    implicitWidth: size
    implicitHeight: size
    Accessible.role: Accessible.Graphic
    Accessible.name: "Bigify"

    // shared/shapes.css --shape-cookie12 on a 110.08 box (the icon's 7 % inset).
    readonly property string cookie: "M55.04 0.00 L57.43 0.31 L59.75 1.17 L61.98 2.38 L64.10 3.68 L66.18 4.81 L68.29 5.59 L70.51 5.98 L72.87 6.03 L75.36 5.97 L77.89 6.03 L80.34 6.45 L82.56 7.38 L84.48 8.84 L86.06 10.74 L87.37 12.90 L88.56 15.09 L89.79 17.11 L91.23 18.85 L92.97 20.29 L94.99 21.52 L97.18 22.71 L99.34 24.02 L101.24 25.60 L102.70 27.52 L103.63 29.74 L104.05 32.19 L104.11 34.72 L104.05 37.21 L104.10 39.57 L104.49 41.79 L105.27 43.90 L106.40 45.98 L107.70 48.10 L108.91 50.33 L109.77 52.65 L110.08 55.04 L109.77 57.43 L108.91 59.75 L107.70 61.98 L106.40 64.10 L105.27 66.18 L104.49 68.29 L104.10 70.51 L104.05 72.87 L104.11 75.36 L104.05 77.89 L103.63 80.34 L102.70 82.56 L101.24 84.48 L99.34 86.06 L97.18 87.37 L94.99 88.56 L92.97 89.79 L91.23 91.23 L89.79 92.97 L88.56 94.99 L87.37 97.18 L86.06 99.34 L84.48 101.24 L82.56 102.70 L80.34 103.63 L77.89 104.05 L75.36 104.11 L72.87 104.05 L70.51 104.10 L68.29 104.49 L66.18 105.27 L64.10 106.40 L61.98 107.70 L59.75 108.91 L57.43 109.77 L55.04 110.08 L52.65 109.77 L50.33 108.91 L48.10 107.70 L45.98 106.40 L43.90 105.27 L41.79 104.49 L39.57 104.10 L37.21 104.05 L34.72 104.11 L32.19 104.05 L29.74 103.63 L27.52 102.70 L25.60 101.24 L24.02 99.34 L22.71 97.18 L21.52 94.99 L20.29 92.97 L18.85 91.23 L17.11 89.79 L15.09 88.56 L12.90 87.37 L10.74 86.06 L8.84 84.48 L7.38 82.56 L6.45 80.34 L6.03 77.89 L5.97 75.36 L6.03 72.87 L5.98 70.51 L5.59 68.29 L4.81 66.18 L3.68 64.10 L2.38 61.98 L1.17 59.75 L0.31 57.43 L0.00 55.04 L0.31 52.65 L1.17 50.33 L2.38 48.10 L3.68 45.98 L4.81 43.90 L5.59 41.79 L5.98 39.57 L6.03 37.21 L5.97 34.72 L6.03 32.19 L6.45 29.74 L7.38 27.52 L8.84 25.60 L10.74 24.02 L12.90 22.71 L15.09 21.52 L17.11 20.29 L18.85 18.85 L20.29 17.11 L21.52 15.09 L22.71 12.90 L24.02 10.74 L25.60 8.84 L27.52 7.38 L29.74 6.45 L32.19 6.03 L34.72 5.97 L37.21 6.03 L39.57 5.98 L41.79 5.59 L43.90 4.81 L45.98 3.68 L48.10 2.38 L50.33 1.17 L52.65 0.31 Z"

    // Authored on the icon's 128×128 grid.
    Item {
        width: 128
        height: 128
        scale: root.size / 128
        transformOrigin: Item.TopLeft

        Shape {
            x: 3.46; y: 3.46; width: 110.08; height: 110.08
            rotation: -9
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeWidth: -1
                fillGradient: LinearGradient {
                    x1: 17.45; y1: -10.07; x2: 92.63; y2: 120.15
                    GradientStop { position: 0; color: "#563c7c" }
                    GradientStop { position: 1; color: "#2a1b40" }
                }
                PathSvg { path: root.cookie }
            }
        }
        Shape {
            x: 15.56; y: 15.56; width: 110.08; height: 110.08
            rotation: 12
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeWidth: -1
                fillGradient: LinearGradient {
                    x1: 17.45; y1: -10.07; x2: 92.63; y2: 120.15
                    GradientStop { position: 0; color: "#ffaed9" }
                    GradientStop { position: 1; color: "#e95bb4" }
                }
                PathSvg { path: root.cookie }
            }
        }
        Shape {
            x: 8.96; y: 8.96; width: 110.08; height: 110.08
            rotation: 0
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeWidth: -1
                fillGradient: LinearGradient {
                    x1: 17.45; y1: -10.07; x2: 92.63; y2: 120.15
                    GradientStop { position: 0; color: "#ab73ff" }
                    GradientStop { position: 1; color: "#563c7c" }
                }
                PathSvg { path: root.cookie }
            }
            ShapePath {
                strokeWidth: -1
                fillGradient: RadialGradient {
                    centerX: 33.02; centerY: 26.42; centerRadius: 63.69
                    focalX: 33.02; focalY: 26.42
                    GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 0.26) }
                    GradientStop { position: 1; color: "transparent" }
                }
                PathSvg { path: root.cookie }
            }
        }

        // The kit's "notes" glyph (shared/icons.js) on its 24 grid, white round strokes.
        Shape {
            x: 28.16; y: 29.44; width: 24; height: 24
            scale: 2.88
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeColor: "white"
                strokeWidth: 2.1
                fillColor: "transparent"
                capStyle: ShapePath.RoundCap
                joinStyle: ShapePath.RoundJoin
                PathSvg { path: "M9 18V5.5l11-2V16 M9 18 A2.5 2.5 0 1 1 4 18 A2.5 2.5 0 1 1 9 18 M20 16 A2.5 2.5 0 1 1 15 16 A2.5 2.5 0 1 1 20 16" }
            }
        }
    }
}
