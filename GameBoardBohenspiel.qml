import QtQuick 2.15
import QtQuick.Controls 2.15
import org.kde.kirigami 2.15 as Kirigami
import QtQuick.Layouts 1.15
import Game

Kirigami.Page {
    id: gamePage
    title: "Mancala Game"

    Game {
        id: game
        player: MankalaEngineWrappers.PLAYER_1
        opponent: MankalaEngineWrappers.RANDOM
        variant: MankalaEngineWrappers.BOHNENSPIEL

        onBoardChanged: console.log("Board updated:", board)
    }

    Rectangle {
        id: backgroundRect
        anchors.fill: parent
        color: "#8B4513"
        Image {
            anchors.fill: parent
            source: "qrc:/Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg"
            fillMode: Image.PreserveAspectCrop
            opacity: 0.5 // Subtle background
        }
    }
    Rectangle {
        id: board
        width: Math.min(parent.width * 0.9, 800)
        height: boardContent.height + 120
        anchors.centerIn: parent
        color: "#A0522D"
        border.color: "#5D4037" // Dark brown border
        border.width: 8
        radius: 25
        Rectangle {
            anchors.fill: parent
            anchors.margins: 8
            radius: 18
            color: "transparent"
            Rectangle {
                anchors.fill: parent
                radius: 18
                color: "#C19A6B"
            }
        }

        Item {
            id: boardContent
            anchors.centerIn: parent
            width: row.width
            height: row.height

            Row {
                id: row
                anchors.centerIn: parent
                spacing: 15

                // Player store 2
                Rectangle {
                    width: 80
                    height: holes.height
                    color: "#8B4513" // SaddleBrown
                    border.color: "#3E2723" // Very dark brown
                    border.width: 4
                    radius: 25

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 4
                        radius: 22
                        color: "#A0522D"
                    }

                    Text {
                        text: game.board[0]
                        font.pixelSize: 36
                        color: "#F5F5DC" //beige
                        font.bold: true
                        anchors.centerIn: parent
                    }
                    //player indicator
                    Rectangle {
                        anchors {
                            horizontalCenter: parent.horizontalCenter
                            top: parent.bottom
                            topMargin: 5
                        }
                        width: playerLabel2.width + 20
                        height: playerLabel2.height + 10
                        color: "#5D4037" // Dark brown
                        radius: 8

                        Text {
                            id: playerLabel2
                            text: "Player 2"
                            anchors.centerIn: parent
                            font.pixelSize: 14
                            font.bold: true
                            color: "#F5F5DC" // Beige
                        }
                    }
                }

                // Pits area
                Column {
                    id: holes
                    spacing: 20

                    // Top row
                    Row {
                        spacing: 15
                        layoutDirection: Qt.RightToLeft
                        Repeater {
                            model: game.playerHoles
                            Rectangle {
                                property int holeIndex: game.playerHoles * 2 - index - 1
                                width: 70
                                height: 70
                                radius: width / 2
                                color: "#8B4513" // SaddleBrown
                                border.color: "#3E2723" // Very dark brown
                                border.width: 3

                                Rectangle {
                                    anchors.fill: parent
                                    anchors.margins: 3
                                    radius: width / 2
                                    color: "#A0522D"
                                }

                                Text {
                                    text: game.board[holeIndex + 1]
                                    font.pixelSize: 24
                                    color: "#F5F5DC" // beige
                                    font.bold: true
                                    anchors.centerIn: parent
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    enabled: game.player === MankalaEngineWrappers.PLAYER_2 && game.isValidMove(holeIndex)
                                    onClicked: game.play(holeIndex)
                                }
                            }
                        }
                    }

                    // Bottom row
                    Row {
                        spacing: 15
                        Repeater {
                            model: game.playerHoles
                            Rectangle {
                                property int holeIndex: index
                                width: 70
                                height: 70
                                radius: width / 2
                                color: "#8B4513" // SaddleBrown
                                border.color: "#3E2723" // Very dark brown
                                border.width: 3

                                Rectangle {
                                    anchors.fill: parent
                                    anchors.margins: 3
                                    radius: width / 2
                                    color: "#A0522D" // Sienna
                                }

                                Text {
                                    text: game.board[index + 1]
                                    font.pixelSize: 24
                                    color: "#F5F5DC" // beiige
                                    font.bold: true
                                    anchors.centerIn: parent
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    enabled: game.player === MankalaEngineWrappers.PLAYER_1 && game.isValidMove(holeIndex)
                                    onClicked: game.play(holeIndex)
                                }
                            }
                        }
                    }
                }

                // player store
                Rectangle {
                    width: 80
                    height: holes.height
                    color: "#8B4513" // SaddleBrown
                    border.color: "#3E2723" // Very dark brown
                    border.width: 4
                    radius: 25

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 4
                        radius: 22
                        color: "#A0522D" // Sienna
                    }

                    Text {
                        text: game.board[game.board.length - 1]
                        font.pixelSize: 36
                        color: "#F5F5DC" // Beige
                        font.bold: true
                        anchors.centerIn: parent
                    }

                    // Player indicator moved below the store for better visibility
                    Rectangle {
                        anchors {
                            horizontalCenter: parent.horizontalCenter
                            top: parent.bottom
                            topMargin: 5
                        }
                        width: playerLabel1.width + 20
                        height: playerLabel1.height + 10
                        color: "#5D4037" // Dark brown
                        radius: 8

                        Text {
                            id: playerLabel1
                            text: "Player 1"
                            anchors.centerIn: parent
                            font.pixelSize: 14
                            font.bold: true
                            color: "#F5F5DC" // Beige
                        }
                    }
                }
            }
        }
    }

    Row {
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 20
        }
        spacing: 30

        Button {
            text: "Reset Game"
            onClicked: game.reset()
            background: Rectangle {
                color: "#8B4513" // SaddleBrown
                border.color: "#3E2723" // Very dark brown
                border.width: 2
                radius: 5
            }
            contentItem: Text {
                text: parent.text
                font.pixelSize: 16
                color: "#F5F5DC" // Beige
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            padding: 10
        }

        Button {
            text: "Home"
            onClicked: pageStack.replace(mainMenuPage)
            background: Rectangle {
                color: "#8B4513" // SaddleBrown
                border.color: "#3E2723" // Very dark brown
                border.width: 2
                radius: 5
            }
            contentItem: Text {
                text: parent.text
                font.pixelSize: 16
                color: "#F5F5DC" // Beige
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            padding: 10
        }
    }

    Rectangle {
        id: statusPanel
        anchors {
            top: parent.top
            horizontalCenter: parent.horizontalCenter
            topMargin: 20
        }
        width: statusLayout.width + 30
        height: statusLayout.height + 20
        color: "#5D4037" // Dark brown
        opacity: 0.9
        radius: 8

        ColumnLayout {
            id: statusLayout
            anchors.centerIn: parent
            spacing: 5

            Text {
                text: "Current Player: " + (game.player === MankalaEngineWrappers.PLAYER_1 ? "Player 1" : "Player 2")
                font.bold: true
                font.pixelSize: 16
                color: "#F5F5DC" // Beige
                Layout.alignment: Qt.AlignHCenter
            }

            Text {
                text: "Game Variant: " + (game.variant === MankalaEngineWrappers.OWARE ? "Oware" : "Bohnenspiel")
                font.pixelSize: 14
                color: "#F5F5DC" // Beige
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

  //need to implement game over page logic
}
