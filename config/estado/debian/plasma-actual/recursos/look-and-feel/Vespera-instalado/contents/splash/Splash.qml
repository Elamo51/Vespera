import QtQuick

Rectangle {
    id: root
    color: "#100B1C"
    property int stage

    Image {
        id: logo
        anchors.centerIn: parent
        source: "images/vespera.svg"
        sourceSize: Qt.size(256, 256)
        fillMode: Image.PreserveAspectFit
        opacity: 0
        scale: 0.9
    }

    ParallelAnimation {
        running: true
        NumberAnimation {
            target: logo
            property: "opacity"
            to: 1
            duration: 900
            easing.type: Easing.OutCubic
        }
        NumberAnimation {
            target: logo
            property: "scale"
            to: 1
            duration: 900
            easing.type: Easing.OutCubic
        }
    }
}
