// Copyright (C) 2026 Qt Group.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR GPL-3.0-only
import QtQuick
import QtQuick.Controls.impl
import QtQuick.Templates as T

T.Button {
  id: control

  implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                          implicitContentWidth + leftPadding + rightPadding)
  implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                           implicitContentHeight + topPadding + bottomPadding)

  padding: 6
  horizontalPadding: padding + 2
  spacing: 6

  icon.width: 24
  icon.height: 24
  icon.color: control.checked
              || control.highlighted ? control.palette.brightText : control.flat
                                       && !control.down ? (control.visualFocus ? control.palette.highlight : control.palette.windowText) : control.palette.buttonText

  contentItem: IconLabel {
    spacing: control.spacing
    mirrored: control.mirrored
    display: control.display

    icon: control.icon
    text: control.text
    font: control.font
    color: control.checked
           || control.highlighted ? control.palette.brightText : control.flat
                                    && !control.down ? (control.visualFocus ? control.palette.highlight : control.palette.windowText) : control.palette.buttonText
  }

  background: Rectangle {
    implicitWidth: 100
    implicitHeight: 40
    visible: !control.flat || control.down || control.checked
             || control.highlighted
    color: Color.blend(
             control.checked
             || control.highlighted ? control.palette.dark : "orange",
             control.palette.mid, control.down ? 0.5 : 0.0)
    border.color: control.palette.highlight
    border.width: control.visualFocus ? 2 : 0
    radius: 50
  }
}
