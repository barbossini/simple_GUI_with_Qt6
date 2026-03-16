import QtQuick
import QtQuick.Controls.Basic

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    Row {

        anchors.fill: parent
        spacing: 10
        Button {
            id: button
            text: "Press me (Button)"
            height: 50
            width: 100
            onClicked: {
                console.log("Button clicked")
                button.text = "Pressed"
            }
        }
        DelayButton {
            id: delayButton
            text: "Press me (Delay Button)"
            height: 50
            width: 100
            delay: 1000
            onActivated: {
                console.log("DelayButton activated")
                delayButton.text = "Pressed"
            }
        }
        Switch {
            id: switchControl
            // anchors.horizontalCenter: parent.horizontalCenter
            text: "Switch"
            onCheckedChanged: {
                console.log("Switch state changed to " + checked)
            }
        }
        Column {
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Check Boxes"
            }
            Row {
                CheckBox {
                    id: checkBox1
                    onCheckStateChanged: {
                        console.log("checkbox 1 state changed to : " + checkState)
                    }
                }

                CheckBox {
                    id: checkBox2
                    onCheckStateChanged: {
                        console.log("checkbox 2 state changed to : " + checkState)
                    }
                }

                CheckBox {
                    id: checkBox3
                    tristate: true
                    onCheckStateChanged: {
                        console.log("checkbox 3 state changed to : " + checkState)
                    }
                }
            }
        }
        Column {
            id: radioButtonColumn
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Radio buttons"
            }
            Row {
                RadioButton {
                    id: radioButton1
                    onCheckedChanged: {
                        console.log("radio button 1 state changed to : " + checked)
                    }

                    Text {
                        text: "1"
                    }
                }
                RadioButton {
                    id: radioButton2
                    visible: radioButton3.checked | !radioButton1.checked ? true : false
                    onCheckedChanged: {
                        console.log("radio button 2 state changed to : " + checked)
                    }
                    Text {
                        text: "2"
                    }
                }
                RadioButton {
                    id: radioButton3
                    checked: true
                    onCheckedChanged: {
                        console.log("radio button 3 state changed to : " + checked)
                    }
                    Text {
                        text: "3"
                    }
                }
            }
        }
    }
}
