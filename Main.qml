import QtQuick
import QtQuick.Controls.Basic

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    Column {
        anchors.centerIn: parent
        spacing: 25
        Column {
            spacing: 3
            anchors.horizontalCenter: parent.horizontalCenter
            BusyIndicator {
                id: busyIndicator
                anchors.horizontalCenter: parent.horizontalCenter
                running: true
            }
            Text {
                text: "BusyIndicator"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Column {
            spacing: 3
            anchors.horizontalCenter: parent.horizontalCenter

            PageIndicator {
                id: pageIndicator
                anchors.horizontalCenter: parent.horizontalCenter
                count: 10
                interactive: true
            }
            Text {
                text: "PageIndicator"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                Button {
                    width: 100
                    height: 20
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    onPressed: {
                        if (pageIndicator.currentIndex !== 0
                                && pageIndicator.currentIndex >= 0) {
                            pageIndicator.currentIndex--
                        }
                    }
                    Text {
                        text: "Left Page"
                        anchors.centerIn: parent
                    }
                }
                Button {
                    width: 100
                    height: 20
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    onPressed: {
                        if (pageIndicator.currentIndex !== pageIndicator.count - 1
                                && pageIndicator.currentIndex <= pageIndicator.count - 1) {
                            pageIndicator.currentIndex++
                        }
                    }
                    Text {
                        text: "Right Page"
                        anchors.centerIn: parent
                    }
                }
            }
        }
        Column {
            spacing: 3
            anchors.horizontalCenter: parent.horizontalCenter
            ProgressBar {
                id: progressBar

                property int currentValue: 0
                from: 0
                to: 100
                value: 0
            }
            Timer {
                id: timer
                interval: 50
                repeat: true
                running: true
                onTriggered: {
                    if (progressBar.value < 100) {
                        progressBar.value += 1
                    } else {
                        busyIndicator.running = false
                    }
                }
            }
            Text {
                text: "ProgressBar"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter
            Column {

                Text {
                    text: "ScrollIndicator"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                ListView {
                    height: 100
                    width: 110
                    anchors.horizontalCenter: parent.horizontalCenter
                    ScrollIndicator.vertical: ScrollIndicator {}

                    delegate: Text {
                        text: "Item number " + index
                    }

                    model: model
                }
            }
            Column {
                Text {
                    text: "ScrollBar"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                ListView {
                    height: 100
                    width: 110
                    anchors.horizontalCenter: parent.horizontalCenter
                    ScrollBar.vertical: ScrollBar {}
                    delegate: Text {
                        text: "Item number " + index
                    }
                    model: model
                }
            }
        }
    }
    Column {
        anchors.right: parent.right
        Button {
            id: resetButton
            width: 100
            height: 35
            Text {
                text: "Reset"
                anchors.centerIn: parent
            }

            onPressed: {
                progressBar.value = 0
                busyIndicator.running = true
            }
        }
    }

    ListModel {
        id: model
        ListElement {
            number: 1
        }
        ListElement {
            number: 2
        }
        ListElement {
            number: 3
        }
        ListElement {
            number: 4
        }
        ListElement {
            number: 5
        }
        ListElement {
            number: 6
        }
        ListElement {
            number: 7
        }
        ListElement {
            number: 8
        }
        ListElement {
            number: 9
        }
    }
}
