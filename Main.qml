pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 1440
    height: 1080
    minimumWidth: 640
    minimumHeight: 480

    visible: true
    title: qsTr("Qt Quick Controls")

    /******************************/
    /******** Properties **********/
    /******************************/

    /** ---- window's properties ---- **/

    /* Background */
    property color windowBackgroundColor: "white"

    /* Menu */
    property bool menuEnabled: false

    /* Dialog */
    property bool showStartupDialog: true

    /* Input Controls */
    property bool inputControlsEnabled: false

    /* Component properties */
    Component.onCompleted: dialog.open()

    /******************************/

    /******************************/
    /******** window's content **********/
    /******************************/

    /*** Menu ***/
    menuBar: CustomMenuBar {
        isEnabled: menuEnabled
    }

    /*** Background ***/
    background: Rectangle {
        id: windowBackground
        color: windowBackgroundColor
    }

    /*** Dialog ***/
    CustomStartupDialog {
        id: dialog
    }

    /*** InputControls ***/

    /*** StackView ***/
    /* goal : to navigate between all the views */
    StackView {
        id: stackView

        anchors.fill: parent
        initialItem: welcomeComponent
    }
    Component {
        id: welcomeComponent
        Item {
            id: welcomeItem
            anchors.centerIn: parent
            Text {
                id: welcomeText
                text: "Welcome " + dialog.dialogText
                anchors.centerIn: parent
            }
        }
    }
    /*** InputControls ***/
    Component {
        id: inputControlsComponent
        SplitView {

            Column {
                SplitView.minimumWidth: 300
                SplitView.fillHeight: true
                ComboBox {
                    id: colorComboBox
                    width: 150
                    anchors.horizontalCenter: parent.horizontalCenter

                    model: ListModel {
                        ListElement {
                            Key: "Red"
                        }
                        ListElement {
                            Key: "Green"
                        }
                        ListElement {
                            Key: "Blue"
                        }
                        ListElement {
                            Key: "Others"
                        }
                    }
                }

                Dial {
                    anchors.horizontalCenter: parent.horizontalCenter
                    from: 0
                    to: 1
                    stepSize: 1
                    hoverEnabled: true
                    ToolTip.delay: 1000
                    ToolTip.timeout: 4000
                    ToolTip.visible: hovered
                    ToolTip.text: qsTr("Use this dual to change the shade of the rectangle")
                }
                Slider {

                    id: radiusSlider
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                SpinBox {
                    id: widthSpinBox
                    from: 100
                    to: 800
                    stepSize: 100
                    value: 100
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                SpinBox {
                    id: heightSpinBox
                    from: 100
                    to: 800
                    stepSize: 100
                    value: 100
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
            Column {

                SplitView.minimumWidth: 300
                SplitView.fillHeight: true
                Rectangle {
                    id: rect
                    color: colorComboBox.currentValue
                    width: widthSpinBox.value
                    height: heightSpinBox.value
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }

    /******************************/
}
