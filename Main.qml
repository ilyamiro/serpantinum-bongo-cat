import QtQuick
import Quickshell.Wayland
import qs.sdk

PluginMain {
    id: root

    property int watchers: 0
    property int taps: 0
    property bool leftDown: false
    property bool rightDown: false
    property bool leftNext: true

    readonly property bool watched: watchers > 0
    readonly property bool happy: happyTime.running
    readonly property bool dancing: watched && plugin.setting("music") && plugin.media !== null && plugin.media.playing
    readonly property bool asleep: longIdle.isIdle && !dancing && !happy

    function tap() {
        if (paw.running) return;
        if (leftNext) leftDown = true;
        else rightDown = true;
        leftNext = !leftNext;
        taps++;
        paw.start();
    }

    function pet() {
        happyTime.restart();
    }

    Timer {
        id: paw
        interval: 90
        onTriggered: root.leftDown = root.rightDown = false
    }

    Timer {
        id: happyTime
        interval: 1500
    }

    Timer {
        interval: 480
        repeat: true
        running: root.dancing
        onTriggered: root.tap()
    }

    IdleMonitor {
        enabled: root.watched && root.plugin.setting("typing")
        timeout: 0.05
        respectInhibitors: false
        onIsIdleChanged: if (!isIdle && enabled) root.tap()
    }

    IdleMonitor {
        id: longIdle
        enabled: root.watched && root.plugin.setting("sleep")
        timeout: 60
        respectInhibitors: false
    }

    Ipc {
        function tap() {
            root.tap();
        }

        function pet() {
            root.pet();
        }

        function taps(): int {
            return root.taps;
        }
    }
}
