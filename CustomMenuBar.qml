import QtQuick
import QtQuick.Controls.Basic

Item {
    required property bool isEnabled
    property int currentIndex: 0
    MenuBar {
        id: windowMenuBar

        enabled: isEnabled
        Menu {
            title: "Menu"

            MenuItem {
                text: "InputControls"
                hoverEnabled: true
                ToolTip.delay: 1000
                ToolTip.timeout: 3000
                ToolTip.visible: hovered
                ToolTip.text: qsTr("Open the InputControl panel")
                onTriggered: {
                    currentIndex = 1
                    stackView.pop()
                    stackView.push(inputControlsComponent)
                    console.log("InputControls' menu button clicked!")
                }
            }
            MenuItem {
                text: "Feedback"
                hoverEnabled: true
                ToolTip.delay: 1000
                ToolTip.timeout: 3000
                ToolTip.visible: hovered
                ToolTip.text: qsTr("Open the feedback panel")
                onTriggered: {
                    currentIndex = 2
                    console.log("Feedback's menu button clicked!")
                }
            }
            MenuItem {
                text: "Qt Logos"
                hoverEnabled: true
                ToolTip.delay: 1000
                ToolTip.timeout: 3000
                ToolTip.visible: hovered
                ToolTip.text: qsTr("Open the Qt Logos panel")
                onTriggered: {
                    currentIndex = 3
                    console.log("Qt Logos' menu button clicked!")
                }
            }
            MenuSeparator {}
            MenuItem {
                text: "Re-Enter Name"
                hoverEnabled: true
                ToolTip.delay: 1000
                ToolTip.timeout: 3000
                ToolTip.visible: hovered
                ToolTip.text: qsTr("Re-open the initial panel")

                onTriggered: {
                    currentIndex = 4
                    console.log("Re-Enter Name's menu button clicked!")
                    menuEnabled = !menuEnabled
                    dialog.open()
                }
            }
            MenuItem {
                text: "Title view"
                hoverEnabled: true
                ToolTip.delay: 1000
                ToolTip.timeout: 3000
                ToolTip.visible: hovered
                ToolTip.text: qsTr("Open title view panel")
                onTriggered: {
                    currentIndex = 5
                    console.log("Title view's menu button clicked!")
                }
            }
        }
    }
}
