import QtQuick
import QtQuick.VirtualKeyboard

Item {
    id: bar
    property bool shown: false
    readonly property bool open: shown && Qt.inputMethod.visible
    readonly property int margin: 24

    component PillButton: Rectangle {
        id: pill
        property string text
        property bool highlighted: false
        signal clicked()
        width: pillLabel.implicitWidth + 40
        height: 40
        radius: 12
        opacity: enabled ? 1 : 0.4
        color: pillArea.containsMouse && enabled ? "#241A3D" : "#181029"
        border.width: 1
        border.color: highlighted ? "#B875DC" : "#3A2D5C"
        Text {
            id: pillLabel
            anchors.centerIn: parent
            text: pill.text
            color: "#F3ECFF"
            font.pixelSize: 14
        }
        MouseArea {
            id: pillArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked: pill.clicked()
        }
    }

    InputPanel {
        id: panel
        active: bar.open
        visible: bar.open
        width: bar.width
        y: bar.open ? bar.height - height : bar.height
    }

    PillButton {
        text: bar.shown ? "Quitar teclado virtual" : "Teclado virtual"
        highlighted: bar.shown
        x: bar.margin
        y: bar.height - height - bar.margin - (bar.open ? panel.height : 0)
        onClicked: {
            bar.shown = !bar.shown
            if (bar.shown) Qt.inputMethod.show()
            else Qt.inputMethod.hide()
        }
    }

    Row {
        spacing: 12
        visible: !bar.open
        anchors.right: parent.right
        anchors.rightMargin: bar.margin
        anchors.bottom: parent.bottom
        anchors.bottomMargin: bar.margin
        PillButton {
            text: "Reiniciar"
            enabled: sddm.canReboot
            onClicked: sddm.reboot()
        }
        PillButton {
            text: "Apagar"
            enabled: sddm.canPowerOff
            onClicked: sddm.powerOff()
        }
    }
}
