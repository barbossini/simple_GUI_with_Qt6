import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    property bool pageOpen: false
    property bool frameOpen: false
    property bool scrollViewOpen: false
    property bool advancedPageOpen: false
    property bool splitViewOpen: false
    footer: ToolBar {
        id: toolBar
        Row {
            height: 50
            width: window.width
            ToolButton {
                text: "Push Page"
                width: parent.width / 6
                height: parent.height
                enabled: !pageOpen
                onClicked: {
                    stackView.push(pageComponent)
                }
            }
            ToolButton {
                text: "Push Frame"
                width: parent.width / 6
                height: parent.height
                enabled: !frameOpen
                onClicked: {
                    stackView.push(frameComponent)
                }
            }
            ToolButton {
                text: "Push ScrollView"
                width: parent.width / 6
                height: parent.height
                enabled: !scrollViewOpen
                onClicked: {
                    stackView.push(scrollViewComponent)
                }
            }
            ToolButton {
                text: "Push split view"
                width: parent.width / 6
                height: parent.height
                enabled: !splitViewOpen
                onClicked: {
                    stackView.push(splitViewComponent)
                }
            }

            ToolButton {
                text: "Push adbanced Page"
                width: parent.width / 6
                height: parent.height
                enabled: !advancedPageOpen
                onClicked: {
                    stackView.push(advancedPageComponent)
                }
            }

            ToolSeparator {
                orientation: Qt.Vertical
            }
            ToolButton {
                text: "Pop"
                width: parent.width / 6
                height: parent.height
                onClicked: {
                    stackView.pop()
                }
                enabled: pageOpen || frameOpen || scrollViewOpen
                         || combinedContainersOpen
            }
        }
    }

    StackView {
        id: stackView
        initialItem: paneComponent
        anchors.fill: parent
    }
    Component {
        id: paneComponent
        Pane {
            id: pane
            Text {
                anchors.centerIn: parent
                text: "Pane"
                font.pointSize: 20
            }
        }
    }

    Component {
        id: pageComponent
        Page {
            id: page
            header: Rectangle {
                width: window.width
                height: 30
                color: "lightgray"
                Text {
                    anchors.centerIn: parent
                    font.pointSize: 18
                    text: "Header"
                }
            }
            footer: Rectangle {
                width: window.width
                height: 30
                color: "lightgray"

                Text {
                    anchors.centerIn: parent
                    font.pointSize: 18
                    text: "Footer"
                }
            }
            Text {
                anchors.centerIn: parent
                text: "Page"
            }
            Component.onCompleted: pageOpen = true
            Component.onDestruction: pageOpen = false
        }
    }
    Component {
        id: frameComponent

        Frame {
            id: frame
            Row {
                anchors.centerIn: parent
                spacing: 10

                Frame {
                    height: 150
                    width: 150

                    Text {
                        anchors.centerIn: parent
                        font.pointSize: 20
                        text: "Frame"
                    }
                }
            }
            Component.onCompleted: frameOpen = true
            Component.onDestruction: frameOpen = false
        }
    }

    Component {
        id: scrollViewComponent

        ScrollView {
            id: scrollView
            Column {
                anchors.centerIn: parent
                Repeater {
                    model: 100
                    delegate: Text {
                        text: "ScrollView item : " + index
                        font.pointSize: 20
                    }
                }
            }
            Component.onCompleted: scrollViewOpen = true
            Component.onDestruction: scrollViewOpen = false
        }
    }

    Component {
        id: advancedPageComponent
        Page {
            id: advancedPage
            Column {
                spacing: 15
                padding: 5
                Row {
                    spacing: 15
                    padding: 5
                    Repeater {
                        id: repeaterRow1
                        model: 5
                        Rectangle {
                            anchors.horizontalCenter: window.horizontalCenter

                            width: window.width / 6
                            height: (window.height - 30) / 6
                            color: Qt.rgba(Math.random(), Math.random(),
                                           Math.random())
                            radius: width / 2
                        }
                    }
                }
                Row {
                    spacing: 30
                    padding: 0
                    Repeater {
                        id: repeaterRow2
                        model: 3
                        Rectangle {
                            anchors.horizontalCenter: window.horizontalCenter
                            width: window.width / 4
                            height: (window.height - 30) / 4
                            color: "black"
                            radius: width / 2
                        }
                    }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: "black"
                    text: "Text into the advanced page component"
                }
            }

            Component.onCompleted: advancedPageOpen = true
            Component.onDestruction: advancedPageOpen = false
        }
    }
    Component {
        id: splitViewComponent
        SplitView {
            id: splitView
            anchors.fill: parent
            Row {
                Rectangle {
                    width: 100
                    height: 44
                    radius: 5
                    border.color: "black"
                    Column {
                        anchors.centerIn: parent
                        Label {
                            text: "input : "
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        TextInput {
                            text: "Set a value here.."
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }
                Rectangle {
                    width: 200
                    height: 100
                    radius: 20
                }
            }
            Column {
                Repeater {
                    model: 10
                    Rectangle {
                        width: 10
                        height: 10
                        radius: width / 2
                        color: Qt.rgba(Math.random(), Math.random(),
                                       Math.random())
                    }
                }
            }
        }
    }
}
