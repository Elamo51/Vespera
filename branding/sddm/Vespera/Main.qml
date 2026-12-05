import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#100B1C"

    property string statusMessage: ""

    function attemptLogin() {
        if (usernameInput.text.trim() === "") {
            statusMessage = "Introduce tu nombre de usuario."
            usernameInput.forceActiveFocus()
            return
        }

        if (passwordInput.text === "") {
            statusMessage = "Introduce tu contraseña."
            passwordInput.forceActiveFocus()
            return
        }

        if (sessionSelector.currentIndex < 0) {
            statusMessage = "Selecciona una sesión."
            return
        }

        statusMessage = "Comprobando credenciales..."
        sddm.login(
            usernameInput.text,
            passwordInput.text,
            sessionSelector.currentIndex
        )
    }

    Connections {
        target: sddm

        function onLoginFailed() {
            root.statusMessage = "Usuario o contraseña incorrectos."
            passwordInput.text = ""
            passwordInput.forceActiveFocus()
        }
    }

    Rectangle {
        width: 850
        height: 850
        radius: 425
        color: "#241A3D"
        opacity: 0.35
        anchors.centerIn: parent
    }

    Column {
        width: 420
        spacing: 20
        anchors.centerIn: parent

        Image {
            source: Qt.resolvedUrl("assets/vespera.svg")
            width: 100
            height: 100
            fillMode: Image.PreserveAspectFit
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "VESPERA"
            color: "#F3ECFF"
            font.pixelSize: 34
            font.bold: true
            font.letterSpacing: 7
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "Bienvenido de nuevo"
            color: "#B9AAD8"
            font.pixelSize: 16
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Rectangle {
            width: parent.width
            height: 370
            radius: 18
            color: "#181029"
            border.color: "#392750"
            border.width: 1

            Column {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 10

                Text {
                    text: "Usuario"
                    color: "#B9AAD8"
                    font.pixelSize: 13
                }

                TextField {
                    id: usernameInput
                    width: parent.width
                    height: 42
                    text: userModel.lastUser
                    placeholderText: "Nombre de usuario"
                    color: "#F3ECFF"
                    placeholderTextColor: "#807397"

                    background: Rectangle {
                        color: "#241A3D"
                        radius: 9
                        border.color: usernameInput.activeFocus
                            ? "#B875DC" : "#392750"
                    }

                    onAccepted: passwordInput.forceActiveFocus()
                }

                Text {
                    text: "Contraseña"
                    color: "#B9AAD8"
                    font.pixelSize: 13
                }

                TextField {
                    id: passwordInput
                    width: parent.width
                    height: 42
                    placeholderText: "Contraseña"
                    echoMode: TextInput.Password
                    color: "#F3ECFF"
                    placeholderTextColor: "#807397"

                    background: Rectangle {
                        color: "#241A3D"
                        radius: 9
                        border.color: passwordInput.activeFocus
                            ? "#B875DC" : "#392750"
                    }

                    onAccepted: root.attemptLogin()
                }

                Text {
                    text: "Tipo de sesión"
                    color: "#B9AAD8"
                    font.pixelSize: 13
                }

                ComboBox {
                    id: sessionSelector
                    width: parent.width
                    height: 42
                    model: sessionModel
                    textRole: "name"
                    currentIndex: sessionModel.lastIndex >= 0
                        ? sessionModel.lastIndex : 0

                    background: Rectangle {
                        color: "#241A3D"
                        radius: 9
                        border.color: "#392750"
                    }

                    contentItem: Text {
                        leftPadding: 12
                        text: sessionSelector.displayText
                        color: "#F3ECFF"
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: 14
                    }
                }

                Text {
                    id: statusLabel
                    width: parent.width
                    text: root.statusMessage
                    color: "#FF5470"
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                }

                Button {
                    width: parent.width
                    height: 44
                    text: "Iniciar sesión"
                    enabled: sessionSelector.currentIndex >= 0

                    onClicked: root.attemptLogin()

                    contentItem: Text {
                        text: "Iniciar sesión"
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    background: Rectangle {
                        radius: 9
                        opacity: parent.enabled ? 1 : 0.5

                        gradient: Gradient {
                            GradientStop {
                                position: 0.0
                                color: "#B875DC"
                            }
                            GradientStop {
                                position: 1.0
                                color: "#E0409F"
                            }
                        }
                    }
                }
            }
        }

        Text {
            text: "VESPERA LINUX"
            color: "#807397"
            font.pixelSize: 11
            font.letterSpacing: 3
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    Text {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        text: Qt.formatDateTime(new Date(), "dddd, d MMMM · HH:mm")
        color: "#B9AAD8"
        font.pixelSize: 14
    }
    BottomBar { anchors.fill: parent; z: 100 }
}
