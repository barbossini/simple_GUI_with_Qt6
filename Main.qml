import QtQuick
import QtQuick.Controls.Basic

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    Column {

        anchors.fill: parent
        spacing: 10

        Slider {
            id: slider
            anchors.horizontalCenter: parent.horizontalCenter
            from: 0
            to: 100
            stepSize: 1
        }
        Text {
            id: sliderLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Slider value : " + slider.value
        }
        RangeSlider {
            id: rangeSlider
            anchors.horizontalCenter: parent.horizontalCenter
            from: 0
            to: 1000
            stepSize: 1
            first.value: 1
            second.value: 999
            snapMode: Slider.SnapAlways
        }
        Text {
            id: rangeSliderLabel
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Left Value : " + parseInt(
                      rangeSlider.first.value) + " | Right Value : " + parseInt(
                      rangeSlider.second.value)
        }

        Dial {
            id: dial
            anchors.horizontalCenter: parent.horizontalCenter
            from: 0
            to: 100
            stepSize: 1
            value: slider.focus ? slider.value : spinBox.focus ? spinBox.value * 20 : 0
            Text {
                anchors.centerIn: parent
                text: dial.value
                font.pointSize: 20
            }
        }
        SpinBox {
            id: spinBox
            anchors.horizontalCenter: parent.horizontalCenter
            from: 0
            to: 5
            editable: true

            // focus: (value >= 0)
        }

        Tumbler {
            id: tumbler
            wrap: true
            height: 100
            anchors.horizontalCenter: parent.horizontalCenter
            model: ListModel {
                ListElement {
                    key: "First"
                }
                ListElement {
                    key: "Second"
                }
                ListElement {
                    key: "Third"
                }
                ListElement {
                    key: "Forth"
                }
                ListElement {
                    key: "Fifth"
                }
                ListElement {
                    key: "Sixth"
                }
            }

            delegate: Rectangle {
                required property string key
                required property int index

                anchors.horizontalCenter: parent.horizontalCenter
                color: "lightgray"
                opacity: 1.0 - Math.abs(
                             Tumbler.displacement) / (Tumbler.tumbler.visibleItemCount / 2)
                Text {
                    anchors.centerIn: parent
                    text: key
                }
            }
        }

        ComboBox {
            id: comboBox
            width: 150
            editable: true
            anchors.horizontalCenter: parent.horizontalCenter
            model: ListModel {
                ListElement {
                    key: "First"
                }
                ListElement {
                    key: "Second"
                }
                ListElement {
                    key: "Third"
                }
                ListElement {
                    key: "Forth"
                }
                ListElement {
                    key: "Fifth"
                }
                ListElement {
                    key: "Sixth"
                }
            }
            onAccepted: {
                if (find(editText === -1))
                    model.set(currentIndex, {
                                  "key": editText
                              })
            }
        }

        TextField {
            id: textField
            anchors.horizontalCenter: parent.horizontalCenter
            width: 200
            placeholderText: "This is a TextField"
        }
        TextArea {
            id: textArea
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 200
            placeholderText: "This is a TextArea"
        }
    }
}
