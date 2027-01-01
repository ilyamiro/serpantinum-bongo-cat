import QtQuick
import qs.sdk

BarFace {
    id: root

    padding: s(8)
    tooltip: plugin.main && plugin.main.taps > 0 ? plugin.t("taps", "Taps: {count}").replace("{count}", plugin.main.taps) : plugin.name
    onClicked: if (plugin.main) plugin.main.pet()

    Cat {
        plugin: root.plugin
        tint: plugin.theme.accentColor(plugin.setting("barAccent", "#ffffff"))
        live: root.visible && root.barShown && !root.isPreview
        height: root.isVertical ? width / ratio : Math.round(root.barHeight * 0.76)
        width: root.isVertical ? Math.round(root.barHeight * 0.86) : height * ratio
    }
}
