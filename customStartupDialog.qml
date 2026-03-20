import QtQuick
import QtQuick.Controls.Basic

/*** Dialog ***/
Dialog {
    id: infoDialog
    modal: true
    closePolicy: Dialog.NoAutoClose
    anchors.centerIn: window.contentItem
    standardButtons: Dialog.Ok
    property string dialogText: "Unknown"
    onAccepted: {
        menuEnabled = !menuEnabled
        infoDialog.dialogText = textFieldDialog.text
        console.log("Name : " + textFieldDialog.text)
        infoDialog.close()
    }

    Column {
        padding: 10
        Text {
            id: text1Dialog
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("Welcome on this app !")
        }
        Text {
            id: text2Dialog
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("What is your name ?")
        }
        TextField {
            id: textFieldDialog
            anchors.horizontalCenter: parent.horizontalCenter
            placeholderText: "Enter you name here.."
            focus: true
            onAccepted: {
                infoDialog.accept()
            }
        }
    }
}
