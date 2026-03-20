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

    /******************************/
}
