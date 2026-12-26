import QtQuick
import qs.sdk

Widget {
    id: root

    minWidth: 75
    minHeight: 50

    Cat {
        anchors.fill: parent
        plugin: root.plugin
        live: root.visible && !root.previewMode
    }

    TapHandler {
        enabled: !root.editing && !root.previewMode
        onTapped: if (root.plugin.main) root.plugin.main.pet()
    }
}
