import QtQuick
import "my_button_impl.js" as Logic

Rectangle {
  id: root
  implicitHeight: image.height
  implicitWidth: image.width
  color: "white"
  signal clicked

  Image {
    id: image
    anchors.fill: parent
    source: "Qt_Logo.png"
    fillMode: Image.PreserveAspectFit
  }

  MouseArea {
    anchors.fill: parent
    onClicked: function (event) {
      root.clicked()
      Logic.onClicked(root)
    }
  }
}
