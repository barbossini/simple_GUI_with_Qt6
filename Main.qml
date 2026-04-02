pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Fusion
import QThread_tuto

ApplicationWindow {
    width: 640
    height: 480
    visible: true

    ContactsListModel {
        id: contactsModel
    }

    header: Rectangle {
        color: "gray"
        width: parent.width
        height: 40
    }

    background: Rectangle {
        color: "black"
        width: parent.width
        height: parent.width
    }

    footer: Rectangle {
        color: "lightgray"
        width: parent.width
        height: 30
    }

    ListView {
        id: contactsView
        anchors.fill: parent
        model: contactsModel
        delegate: contactsDelegate
    }

    Component {
        id: contactsDelegate
        Rectangle {
            id: rectDelegate
            required property string firstName
            required property string lastName
            required property int age
            required property string phoneNumber

            color: "white"
            border.color: "lightblue"
            height: 50
            implicitWidth: parent.width

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Name : %1 %2 ; Age : %3 ; \nPhoneNumber : %4".arg(
                          rectDelegate.firstName).arg(
                          rectDelegate.lastName).arg(rectDelegate.age).arg(
                          rectDelegate.phoneNumber)
            }
        }
    }

    title: qsTr("C++ Models with QML Views")
}
