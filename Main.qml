import QtQuick
import QtQuick.Controls.Basic

Window {
    width: 640
    height: 480
    visible: true

    Rectangle {
        width: 580
        height: 400
        border.color: "black"
        anchors.centerIn: parent

        /***********************************************************/
        /********************** ListModel **************************/
        /***********************************************************/
        ListModel {
            id: contactsModel

            ListElement {
                firstName: "John"
                lastName: "Doe"
                age: 49
                phoneNumber: "111-111-1111"
            }

            ListElement {
                firstName: "Jane"
                lastName: "Doe"
                age: 48
                phoneNumber: "222-222-2222"
            }

            ListElement {
                firstName: "George"
                lastName: "Doe"
                age: 12
                phoneNumber: "333-333-3333"
            }
        }
        /***********************************************************/
        /********************* ListDelegate ************************/
        /***********************************************************/
        Component {
            id: contactsDelegate

            Rectangle {
                id: delegateRect

                required property string firstName
                required property string lastName
                required property string age
                required property string phoneNumber

                height: 50
                width: parent.width
                border.color: "black"

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 5
                    text: "Name: %1 %2 \nAge: %3 \nPhone: %4".arg(
                              delegateRect.firstName).arg(
                              delegateRect.lastName).arg(delegateRect.age).arg(
                              delegateRect.phoneNumber)
                }
            }
        }

        /***********************************************************/
        /*********************** ListView **************************/
        /***********************************************************/
        ListView {
            id: contactsView
            anchors.fill: parent
            model: contactsModel
            delegate: contactsDelegate
        }
    }

    title: qsTr("Hello World")
}
