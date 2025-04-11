import QtQuick 2.15
import QtQuick.Controls 2.15
import org.kde.kirigami 2.15 as Kirigami
import QtQuick.Layouts 1.15
import Game

Kirigami.Page {
    id: owareRules
    title: "How to Play Mancala"

    Image {
        id: backgroundImg
        source: "qrc:/Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg"
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        opacity: 1.0
    }
    // Game {
    //       id: gameBackend
    //       player: MankalaEngineWrappers.PLAYER_1
    //       opponent: MankalaEngineWrappers.RANDOM
    //       variant: MankalaEngineWrappers.OWARE
    //   }
    Button {
        text: "Play Game"
        width: 150
        height: 40
        anchors.topMargin: 20
        anchors.top: contentRect.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        onClicked: {
            console.info("Game instance:", gameBackend)
            console.info("Is game null?", gameBackend === null)
            console.info("Board:", gameBackend.board)

            pageStack.replace(gamePage2 /*, {
                game: gameBackend
            }*/)
        }
    }
    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: 0.1
    }

    Rectangle {
        id: contentRect
        width: Math.min(parent.width * 0.8, 600)
        height: Math.min(parent.height * 0.8, 500)
        color: "#FFFFFF"
        radius: 12
        opacity: 0.9
        anchors.centerIn: parent

        ScrollView {
            id: scrollView
            anchors {
                fill: parent
                margins: 20
            }
            clip: true
            ScrollBar.vertical.policy: ScrollBar.AlwaysOn

            Column {
                id: contentColumn
                width: scrollView.width - 20
                spacing: 20

                Label {
                    width: parent.width
                    text: "Mancala is a strategic board game where players collect seeds in their store. Basic rules:"
                    wrapMode: Text.WordWrap
                    font.bold: true
                    font.pixelSize: 16
                    color: "black"
                }

                Kirigami.Separator{
                    Layout.fillWidth:true
                }
                Label {
                    width: parent.width
                    text: "Rules for Oware"
                    wrapMode: Text.WordWrap
                    font.bold: true
                    font.pixelSize: 16
                    color: "black"
                }

                Label {
                    width: parent.width
                    text: "1. The game board has two rows of six pits.\n" +
                          "2. Players take turns distributing seeds counter-clockwise.\n" +
                          "3. If the last seed lands in your store, you get another turn.\n" +
                          "4. The game ends when one side is empty.\n" +
                          "5. The player with the most seeds wins.\n\n" +
                          "Additional Tips:\n" +
                          "• Plan your moves carefully to land in your store\n" +
                          "• Try to keep seeds on your side of the board\n" +
                          "• Watch out for opportunities to capture opponent's seeds\n" +
                          "• Consider the distribution of seeds when planning moves\n"+
                          "• Added a scroll view to instructions Page "


                    wrapMode: Text.WordWrap
                    color: "black"
                    lineHeight: 1.2
                }
                Kirigami.Separator{
                    Layout.fillWidth:true
                }

            }
        }
    }
}
