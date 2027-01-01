import QtQuick
import QtQuick.Effects
import QtQuick.Window
import qs.sdk

Item {
    id: root

    required property var plugin
    property bool live: true
    property color tint: "#ffffff"

    readonly property real ratio: 355 / 210
    readonly property var main: live ? plugin.main : null
    readonly property string pose: main === null ? "up" : (main.leftDown ? "left" : (main.rightDown ? "right" : "up"))
    readonly property bool happy: main !== null && main.happy
    readonly property bool asleep: main !== null && main.asleep

    property var _watching: null

    function _watch(main) {
        if (_watching === main) return;
        if (_watching) _watching.watchers--;
        _watching = main;
        if (main) main.watchers++;
    }

    onMainChanged: _watch(main)
    Component.onCompleted: _watch(main)
    Component.onDestruction: _watch(null)

    component Art: Image {
        property string name

        source: root.plugin.dir + "art/" + name + ".svg"
        sourceSize: Qt.size(Math.ceil(width * Screen.devicePixelRatio), Math.ceil(height * Screen.devicePixelRatio))
        smooth: true
    }

    Item {
        id: cat

        width: Math.min(root.width, root.height * root.ratio)
        height: width / root.ratio
        anchors.centerIn: parent

        Item {
            anchors.fill: parent
            layer.enabled: !Qt.colorEqual(root.tint, "#ffffff")
            layer.effect: MultiEffect {
                colorization: 1
                colorizationColor: root.tint
            }

            Repeater {
                model: ["up", "left", "right"]

                Art {
                    required property string modelData

                    anchors.fill: parent
                    name: modelData
                    visible: root.pose === modelData
                }
            }

            Art {
                anchors.fill: parent
                name: "blink"
                visible: root.happy || root.asleep
            }
        }

        Art {
            width: cat.width * 0.24
            height: width * 75 / 92
            name: "heart"
            visible: root.happy
        }

        PluginText {
            x: cat.width * 0.08
            visible: root.asleep
            text: "z"
            font.pixelSize: Math.max(8, cat.height * 0.3)
            font.bold: true
        }
    }
}
