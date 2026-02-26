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
                lastName: "Doe "
                age: 49
                phoneNumber: "111-111-1111"
            }

            ListElement {
                firstName: "Jane"
                lastName: "Doe "
                age: 48
                phoneNumber: "222-222-2222"
            }

            ListElement {
                firstName: "George"
                lastName: "Doe "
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
                required property int index
                property ItemView listView: ListView.view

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
                /** Interaction with QML ListModel / ListView **/
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true

                    onReleased: {
                        delegateRect.color = "white"
                        delegateRect.listView.currentIndex = delegateRect.index
                    }
                    onPressed: {
                        delegateRect.color = "gray"
                    }
                    onEntered: {

                        delegateRect.color = "lightgray"
                    }
                    onExited: {

                        delegateRect.color = "white"
                    }
                }
                Keys.onDeletePressed: {
                    delegateRect.listView.model.remove(
                                delegateRect.listView.currentIndex)
                }
                Keys.onEnterPressed: {
                    listView.model.insert(contactsView.currentIndex, {
                                              "firstName": delegateRect.firstName,
                                              "lastName": delegateRect.lastName,
                                              "age": delegateRect.age,
                                              "phoneNumber": delegateRect.phoneNumber
                                          })
                }
            }
        }

        /************************ Header ****************************/
        Component {
            id: contactsHeader
            Rectangle {
                id: headerRect
                border.color: "red"
                color: "red"
                opacity: 0.15
                height: 10
                width: parent.width
            }
        }
        /************************ Footer ****************************/
        Component {
            id: contactsFooter
            Rectangle {
                id: footerRect
                border.color: "green"
                color: "green"
                opacity: 0.15
                height: 20
                width: parent.width
            }
        }
        /************************ Section ***************************/
        Component {
            id: contactsSection
            Rectangle {
                id: sectionRect
                required property string section

                height: 30
                width: parent.width
                border.color: "black"
                color: "lightblue"

                Text {
                    anchors.centerIn: parent
                    text: sectionRect.section + "Family"
                    font.bold: true
                    font.pointSize: 12
                }
            }
        }

        /********************** Hightlight **************************/
        Component {
            id: contactsHighlight
            Rectangle {
                id: highlightRect
                border.color: "yellow"
                color: "yellow"
                opacity: 0.15
                z: 2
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
            header: contactsHeader
            footer: contactsFooter

            orientation: ListView.Vertical

            section.delegate: contactsSection
            section.criteria: ViewSection.FullString
            section.labelPositioning: ViewSection.InlineLabels
            section.property: "lastName"

            highlightFollowsCurrentItem: true
            highlight: contactsHighlight
            highlightMoveDuration: 1
            highlightResizeDuration: 1
            focus: true
        }
    }

    title: qsTr("Hello World")
}
