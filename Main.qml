import QtQuick

Window {
    minimumWidth: 640
    minimumHeight: 480
    visible: true
    Column {
        anchors.fill: parent
        Rectangle {
            id: textEditBackground
            width: parent.width
            height: parent.height / 3
            color: "white"
            border.color: "black"
            border.width: 3
            TextEdit {
                property string data: "Not connected"
                id: textEditArea
                font.bold: true
                text: data
                anchors.fill: parent
            }
        }
        Rectangle {
            id: configurationBackground
            width: parent.width
            height: parent.height / 3 * 2
            color: "grey"
            border.color: Qt.darker(configurationBackground.color)
            border.width: 2
            Row {
                anchors.fill: parent
                Rectangle {
                    id: buttonAndLEDBackground
                    width: parent.width / 2
                    height: parent.height
                    color: Qt.darker("white")
                    property bool enable: false
                    Column {
                        anchors.centerIn: parent
                        spacing: 20
                        Rectangle {
                            id: enableButton
                            width: 50
                            height: 50
                            color: "black"
                            radius: width / 2
                            anchors {
                                horizontalCenter: parent.horizontalCenter
                            }
                            MouseArea {
                                anchors.fill: parent
                                acceptedButtons: Qt.LeftButton | Qt.RightButton
                                onPressed: mouse => {
                                               if (mouse.button === Qt.LeftButton)
                                               buttonAndLEDBackground.enable = true
                                               else if (mouse.button === Qt.RightButton)
                                               buttonAndLEDBackground.enable = false
                                           }
                            }
                            Text {
                                text: buttonAndLEDBackground.enable ? "DISABLE" : "ENABLE"
                                color: "white"
                                anchors.centerIn: parent
                            }
                        }
                        Rectangle {
                            id: led
                            width: 30
                            height: 30
                            color: buttonAndLEDBackground.enable ? "green" : "red"
                            radius: width / 2
                            anchors {
                                horizontalCenter: parent.horizontalCenter
                            }
                        }
                    }
                }
                Rectangle {
                    id: setupParametersBackground
                    width: parent.width / 2
                    height: parent.height
                    Column {
                        anchors.fill: parent
                        spacing: 10
                        Rectangle {
                            id: parametersArea
                            color: Qt.lighter("grey")
                            width: parent.width
                            height: parent.height / 5 * 4
                        }
                        Rectangle {
                            id: setupButton
                            color: "black"
                            width: 50
                            height: 50
                            radius: width / 2
                            anchors.horizontalCenter: parent.horizontalCenter
                            Text {
                                text: "SET"
                                color: "white"
                                anchors.centerIn: parent
                            }
                            MouseArea {
                                anchors.fill: parent
                                onPressed: mouse => {
                                               if (mouse.button === Qt.LeftButton) {
                                                   console.log(
                                                       "Reset button pressed")
                                               }
                                           }
                            }
                        }
                    }
                }
            }
        }
    }

    title: qsTr("Hello World")
}
