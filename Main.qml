pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic
import Qt.labs.qmlmodels

Window {
    id: window
    width: 640
    height: 480
    visible: true

    TableModel {
        id: contactsModel

        TableModelColumn {
            display: "firstName"
        }
        TableModelColumn {
            display: "lastName"
        }
        TableModelColumn {
            display: "age"
        }
        TableModelColumn {
            display: "phoneNumber"
        }

        rows: [{
                "firstName": "John",
                "lastName": "Doe",
                "age": "49",
                "phoneNumber": "222-222-2222"
            }, {
                "firstName": "Jane",
                "lastName": "Down",
                "age": "45",
                "phoneNumber": "333-222-2222"
            }, {
                "firstName": "George",
                "lastName": "Lee",
                "age": "29",
                "phoneNumber": "444-222-2222"
            }, {
                "firstName": "David",
                "lastName": "Gold",
                "age": "23",
                "phoneNumber": "555-222-2222"
            }]
    }

    Component {
        id: contactsDelegate
        Rectangle {
            id: delegateRect
            required property bool current
            required property string display

            implicitWidth: 100
            implicitHeight: 50
            color: current ? "pink" : "lightgray"
            border.width: current ? 2 : 0
            Text {
                id: delegateText
                text: delegateRect.display
                padding: 12
                anchors.fill: parent
            }
        }
    }

    ListModel {
        id: contactsHHeaderModel
        ListElement {
            display: "First Name"
        }
        ListElement {
            display: "Last Name"
        }
        ListElement {
            display: "Age"
        }
        ListElement {
            display: "Phone Number"
        }
    }

    Component {
        id: contactsHHeaderDelegate
        Text {
            id: delegateText
            required property string display
            text: display
            padding: 12
            Rectangle {
                anchors.fill: parent
                color: "gray"
                z: -1
            }
        }
    }

    HorizontalHeaderView {
        id: contactsHHeader

        anchors {
            left: scrollView.left
            top: parent.top
        }

        // textRole: "display"
        syncView: contactsView
        // clip: true
        model: contactsHHeaderModel
        delegate: contactsHHeaderDelegate
    }

    VerticalHeaderView {
        id: contactsVHeader
        anchors {
            left: parent.left
            top: scrollView.top
        }
        syncView: contactsView
        clip: true
    }

    ScrollView {
        id: scrollView
        anchors {
            left: contactsVHeader.right
            top: contactsHHeader.bottom
            right: parent.right
            bottom: parent.bottom
        }
        clip: true

        TableView {
            id: contactsView
            anchors.fill: parent
            columnSpacing: 1
            rowSpacing: 1
            resizableColumns: true
            resizableRows: true
            model: contactsModel
            delegate: contactsDelegate

            selectionModel: ItemSelectionModel {
                model: contactsView.model
            }
        }
    }

    title: qsTr("Hello World")
}
