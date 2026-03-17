import QtQuick
import QtQuick.Controls.Basic

Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    Column {
        spacing: 15
        anchors.centerIn: parent
        Button {
            id: popupButton

            text: "Open popup"
            width: root.width / 3

            onClicked: {
                popup.open()
            }
        }
        Button {
            id: dialogButton
            text: "Open dialog"
            width: root.width / 3
            onClicked: {
                dialog.open()
            }
        }
        Button {
            id: drawerButton
            text: "Open drawer"
            width: root.width / 3
            onClicked: {
                drawer.open()
            }
        }

        Button {
            id: menuButton
            text: "Open menu"
            width: root.width / 3
            onClicked: {
                var xPos = parent.x + menuButton.pressX
                var yPos = parent.y + menuButton.y + menuButton.pressY
                menu.popup(xPos, yPos)
            }
        }
        /*---------------------------------------------------*/
        Button {
            id: toolTipButton
            text: "Hover for one second for ToolTip"
            hoverEnabled: true
            width: root.width / 3
            ToolTip.delay: 1000
            ToolTip.timeout: 3000
            ToolTip.visible: hovered
            ToolTip.text: "This ToolTip is shown after hovering over the button for 1s"
            onClicked: {
                console.log("Clicked the tooltip button")
            }
        }
    }
    /*---------------------------------------------------*/
    /*----------------------Popups-----------------------*/
    /*---------------------------------------------------*/
    Popup {
        id: popup
        height: 100
        width: 250
        anchors.centerIn: parent
        modal: true
        closePolicy: Popup.NoAutoClose
        enter: Transition {
            NumberAnimation {
                property: "scale"
                from: 0.0
                to: 1.0
                duration: 100
            }
        }
        exit: Transition {
            NumberAnimation {
                property: "scale"
                from: 1.0
                to: 0.0
                duration: 100
            }
        }
        /*---------------------------------------------------*/
        Column {
            anchors.fill: parent
            Text {
                text: "Close the Popup window ?"
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
            }
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                spacing: 15
                padding: 5
                Button {
                    id: closeButton
                    width: 100
                    height: 33

                    text: "Close"
                    onClicked: {
                        console.log("Close button clicked")
                        popup.close()
                    }
                }
            }
        }
    }
    /*---------------------------------------------------*/
    Dialog {
        id: dialog
        anchors.centerIn: parent
        height: 100
        width: 250
        standardButtons: Dialog.Ok | Dialog.Cancel
        title: "Dialog"
        onAccepted: {
            console.log("Dialog Accepted")
            dialog.close()
        }
        onRejected: {
            console.log("Dialog Rejected")
            dialog.close()
        }
    }
    /*---------------------------------------------------*/
    Drawer {
        id: drawer
        width: root.width / 2
        height: root.height
        edge: Qt.LeftEdge
        interactive: true

        Column {
            anchors.centerIn: parent
            spacing: 20

            Button {
                height: 40
                width: 100
                text: "OK"

                onClicked: {
                    console.log("Drawer Accepted")
                    drawer.close()
                }
            }
            Button {
                height: 40
                width: 100
                text: "Cancer"

                onClicked: {
                    console.log("Drawer Rejected")
                    drawer.close()
                }
            }
        }
    }

    /*---------------------------------------------------*/
    Menu {
        id: menu

        MenuItem {
            text: "Ok"
            onClicked: console.log("Menu Accepted")
        }
        MenuItem {
            text: "Cancel"
            onClicked: console.log("Menu Rejected")
        }
    }
}
