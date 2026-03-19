import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    property color baseBackgroundColor: "pink"
    property color baseContentItemColor: "lightblue"

    Row {
        anchors.centerIn: parent
        spacing: 20

        Button {
            id: customButton
            height: 100
            width: 200
            text: "Custom Button"
            /***********************************/
            /******* Custom property ***********/
            /***********************************/
            topPadding: customButton.height / 4
            bottomPadding: customButton.height / 4
            leftPadding: customButton.width / 4
            rightPadding: customButton.width / 4
            contentItem: Rectangle {
                id: contentItemRectangle
                color: window.baseContentItemColor
                border.color: "black"

                Text {
                    anchors.centerIn: parent
                    text: "Content Item"
                }
            }

            background: Rectangle {
                id: backgroundRectangle
                color: window.baseBackgroundColor
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Background"
                }
            }

            onPressed: {
                backgroundRectangle.color = Qt.darker(baseBackgroundColor, 1.3)
                contentItemRectangle.color = Qt.darker(baseContentItemColor,
                                                       1.3)
            }

            onReleased: {
                backgroundRectangle.color = Qt.darker(baseBackgroundColor, 1.1)
                contentItemRectangle.color = Qt.darker(baseContentItemColor,
                                                       1.1)
            }
            onHoveredChanged: {
                if (hovered === true) {
                    backgroundRectangle.color = Qt.darker(baseBackgroundColor,
                                                          1.1)
                    contentItemRectangle.color = Qt.darker(
                                baseContentItemColor, 1.1)
                } else {
                    backgroundRectangle.color = baseBackgroundColor
                    contentItemRectangle.color = baseContentItemColor
                }
            }

            /***********************************/
            /***********************************/
            /***********************************/
            onClicked: {
                console.log("Custom button clicked")
            }
        }
        Button {
            id: defaultButton

            height: 100
            width: 200
            text: "Default Button"

            onClicked: console.log("Default button clicked")
        }
    }
}
