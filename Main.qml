// Copyright (C) 2026 Qt Group.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR GPL-3.0-only
pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic
import QThread_tuto


/*
Controls
    Arrow keys: move the current element up and down
    Escape: de-selects the current element
    Delete: deletes the current element
    Tab: inserts a copy of the current element
    Space: sets the current element to "Greg Doe"
    1: opens popup to insert a new entry
    2: deletes entire model
    3 : insert row
 */
Window {
    id: window

    width: 640
    height: 480
    visible: true
    title: qsTr("Contacts ModelView")

    ContactsListModel {
        id: contactsModel
    }

    ListView {
        id: contactsView

        anchors.fill: parent

        delegate: contactsDelegate
        model: contactsModel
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

        Keys.onSpacePressed: {
            if (contactsView.currentIndex < 0) {
                console.log("Must select an element to modify an entry")
            } else {
                let index = contactsView.model.index(contactsView.currentIndex,
                                                     0)
                contactsView.model.setData(index,
                                           "Greg, Doe, 100, 123-456-7890")
            }
        }
        Keys.onDigit0Pressed: {
            if (contactsView.currentIndex < 0) {
                console.log("Must select an element to modify an entry")
            } else {
                let index = contactsView.model.index(contactsView.currentIndex,
                                                     0)
                contactsView.model.insertRows(contactsView.currentIndex, 1,
                                              index.parent)
            }
        }

        Keys.onDeletePressed: {
            if (contactsView.currentIndex < 0) {
                console.log("Must select an element to modify an entry")
            } else {
                let index = contactsView.model.index(contactsView.currentIndex,
                                                     0)
                contactsView.model.removeRows(contactsView.currentIndex, 1,
                                              index.parent)
            }
        }
        Keys.onUpPressed: {
            if (contactsView.currentIndex <= 0) {
                console.log("Out of range")
            } else {
                let sourceIndex = contactsView.model.index(
                    contactsView.currentIndex, 0)
                let destinationIndex = contactsView.model.index(
                    contactsView.currentIndex - 1, 0)
                contactsView.model.moveRows(sourceIndex.parent,
                                            contactsView.currentIndex, 1,
                                            destinationIndex.parent,
                                            contactsView.currentIndex - 1)
            }
        }

        Keys.onDownPressed: {
            if (contactsView.currentIndex >= contactsView.model.rowCount(
                    ) - 1) {
                console.log("Out of range")
            } else {
                let sourceIndex = contactsView.model.index(
                    contactsView.currentIndex, 0)
                let destinationIndex = contactsView.model.index(
                    contactsView.currentIndex + 1, 0)
                contactsView.model.moveRows(sourceIndex.parent,
                                            contactsView.currentIndex, 1,
                                            destinationIndex.parent,
                                            contactsView.currentIndex + 1)
            }
        }
    }

    Component {
        id: contactsDelegate

        Rectangle {
            id: delegateRect

            required property string firstName
            required property string lastName
            required property int age
            required property string phoneNumber
            required property int index
            property ItemView listView: ListView.view

            height: 50
            width: parent ? parent.width : 0
            border.color: "black"

            Text {
                anchors.left: parent.left
                anchors.leftMargin: 5
                text: qsTr("Name: %1 %2 \nAge: %3 \nPhone: %4".arg(
                               delegateRect.firstName).arg(
                               delegateRect.lastName).arg(delegateRect.age).arg(
                               delegateRect.phoneNumber))
            }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true

                onReleased: {
                    delegateRect.listView.currentIndex = delegateRect.index
                    delegateRect.color = "white"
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
        }
    }

    Component {
        id: contactsHeader

        Rectangle {
            id: headerRect

            height: 35
            width: parent.width
            border.color: "black"
            color: "mistyrose"
            z: contactsView.z + 2

            Text {
                anchors.centerIn: parent
                text: qsTr("Contacts List")
                font.pointSize: 18
            }
        }
    }

    Component {
        id: contactsFooter

        Rectangle {
            id: footerRect

            height: 20
            width: parent.width
            border.color: "black"
            color: "mistyrose"
        }
    }

    Component {
        id: contactsHighlight

        Rectangle {
            id: highlightRect

            border.color: "black"
            color: "yellow"
            opacity: 0.15
            z: contactsView.z + 2
        }
    }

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
                text: qsTr(sectionRect.section + " Family")
                font.bold: true
                font.pointSize: 12
            }
        }
    }
}
