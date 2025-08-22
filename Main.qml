import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import "Components"

ApplicationWindow {
    id: window

    width: 800
    height: 480
    visible: true
    title: qsTr("Chat App")

    font.pixelSize: 20

    background: GradientBackground {
        color: Qt.alpha(Backend.theirColor, 0.25)
    }

    RowLayout {
        id: desktopLayout

        anchors {
            fill: parent
            margins: 8
        }
        spacing: 8

        ChatList {
            id: chatList

            Layout.fillWidth: false
            Layout.preferredWidth: 100
            Layout.alignment: Qt.AlignTop
        }

        ColumnLayout {
            spacing: 8

            Layout.fillWidth: false
            Layout.preferredWidth: 300

            ChatHeader {
                id: chatHeader

                Layout.fillWidth: true
            }

            ChatFooter {
                id: chatFooter

                Layout.fillHeight: true
                Layout.fillWidth: true
            }
        }

        ChatFlickable {
            id: chatFlickable

            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }
}
