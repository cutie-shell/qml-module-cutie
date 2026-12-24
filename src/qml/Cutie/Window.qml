import QtQuick
import QtQuick.Window
import Cutie

Window {
    id: root
    visible: true
    readonly property bool isFullScreen: visibility === Window.FullScreen
    readonly property bool isMaximized: visibility === Window.Maximized
    readonly property bool isWindowed: visibility === Window.Windowed

    readonly property bool _needsBackgroundBlur: isWindowed
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        z: -1
        color: "black"
        visible: root._needsBackgroundBlur && !_backgroundBlur.blurred
    }

    BackgroundBlur {
        id: _backgroundBlur
        window: root
        enabled: root._needsBackgroundBlur
    }

    property Item initialPage: null
    readonly property CutiePageStack pageStack: _pageStack

    Component.onCompleted: {
        _pageStack.push(initialPage)
    }

    property CutieToastHandler toastHandler: toastHandler

    CutieToastHandler {
        id: toastHandler
    }

    CutiePageStack {
        id: _pageStack
	    anchors.fill: parent
    }
}