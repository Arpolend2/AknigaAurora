import QtQuick 2.6
import Sailfish.Silica 1.0

ApplicationWindow {
    id: window
    allowedOrientations: Orientation.All
    property var player: null

    cover: Component {
        CoverBackground {
            Row {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: coverActionArea.top
                anchors.margins: Theme.paddingMedium
                spacing: Theme.paddingMedium
                clip: true

                Rectangle {
                    id: bookCover
                    width: visible ? Math.min(parent.height, parent.width * 0.4) : 0
                    height: width
                    anchors.verticalCenter: parent.verticalCenter
                    radius: Theme.paddingSmall
                    color: Theme.secondaryColor
                    visible: window.player && window.player.coverUrl !== ""
                    clip: true

                    Image {
                        anchors.fill: parent
                        source: window.player ? window.player.coverUrl : ""
                        fillMode: Image.PreserveAspectCrop
                        asynchronous: true
                    }
                }

                Column {
                    width: parent.width - (bookCover.visible ? bookCover.width + parent.spacing : 0)
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: Theme.paddingSmall

                    Label {
                        width: parent.width
                        text: window.player ? window.player.bookTitle : "Выберите аудиокнигу"
                        font.pixelSize: Theme.fontSizeSmall
                        wrapMode: Text.Wrap
                        maximumLineCount: 3
                        elide: Text.ElideRight
                    }
                    Label {
                        width: parent.width
                        text: window.player ? window.player.bookAuthor : ""
                        font.pixelSize: Theme.fontSizeExtraSmall
                        color: Theme.secondaryColor
                        elide: Text.ElideRight
                    }
                }
            }
            CoverActionList {
                CoverAction {
                    iconSource: "image://theme/icon-cover-previous"
                    onTriggered: if (window.player && window.player.hasBook)
                                     window.player.seekBy(-15)
                }
                CoverAction {
                    iconSource: window.player && window.player.isPlaying
                                ? "image://theme/icon-cover-pause"
                                : "image://theme/icon-cover-play"
                    onTriggered: if (window.player && window.player.hasBook)
                                     window.player.togglePlayback()
                }
                CoverAction {
                    iconSource: "image://theme/icon-cover-next"
                    onTriggered: if (window.player && window.player.hasBook)
                                     window.player.seekBy(15)
                }
            }
        }
    }

    initialPage: Component {
        Page {
            allowedOrientations: Orientation.All

            Main {
                id: player
                anchors.fill: parent
                Component.onCompleted: window.player = player
                Component.onDestruction: window.player = null
            }
        }
    }
}
