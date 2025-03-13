import QtQuick 2.15
import QtQuick.Controls 2.15
import org.kde.kirigami 2.15 as Kirigami
import QtQuick.Layouts 1.15

Kirigami.Page {
    id: gamePage
    title: "Mancala"
    width: Screen.width
    height: Screen.height

    // Connections to handle backend signals
    Connections {
        target: backend
        function onBoardUpdated() {
            console.info("Board updated from backend")
            // This will trigger when the board state changes
        }
    }

    // Background image
    Image {
        id: backgroundImg
        source: "qrc:/Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg"
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        opacity: 1.0
    }

    // Main game container
    Rectangle {
        id: gameContainer
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.9, 800)
        height: width * 0.4
        color: "#ffffff"
        opacity: 0.9
        radius: 15

        // Score displays
        Rectangle {
            id: player1Score
            width: 80
            height: 80
            radius: 10
            color: "#ffffff"
            border.color: "#4CAF50"
            border.width: 2
            anchors {
                left: parent.left
                top: parent.top
                margins: 20
            }

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 5
                Text {
                    text: "0"  // This would be bound to a score property in backend
                    font.pixelSize: 20
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }

        Rectangle {
            id: player2Score
            width: 80
            height: 80
            radius: 10
            color: "#ffffff"
            border.color: "#2196F3"
            border.width: 2
            anchors {
                right: parent.right
                top: parent.top
                margins: 20
            }

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 5
                Text {
                    text: "0"  // This would be bound to a score property in backend
                    font.pixelSize: 20
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }

        // Mancala board
        Rectangle {
            id: boardContainer
            anchors.centerIn: parent
            width: parent.width * 0.7
            height: parent.height * 0.8
            color: "#8D6E63"
            radius: 20

            // Grid for pits
            Grid {
                id: pitsGrid
                anchors.centerIn: parent
                rows: 2
                columns: 6
                spacing: 10

                Repeater {
                    model: 12

                    Rectangle {
                        width: boardContainer.width / 7
                        height: width
                        radius: width / 2
                        color: "#6D4C41"
                        border.color: "#5D4037"
                        border.width: 2

                        // Stones count - now bound to backend
                        Text {
                            anchors.centerIn: parent
                            text: backend.getStoneCount(index)  // Using context property
                            color: "#FFFFFF"
                            font.pixelSize: parent.width * 0.3
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                // Call backend function when pit is clicked
                                console.info("Pit clicked:", index)
                                backend.makeMove(index)
                            }
                        }
                    }
                }
            }
        }
    }

    // Bottom menu buttons
    RowLayout {
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            margins: 20
        }
        spacing: 20

        Repeater {
            model: [
                { icon: "list-add", text: "Menu" },
                { icon: "help-about", text: "Help" },
                { icon: "go-home", text: "Home" },
                { icon: "view-refresh", text: "Reset" }
            ]

            delegate: Button {
                width: 50
                height: 50

                contentItem: Kirigami.Icon {
                    source: modelData.icon
                    width: 24
                    height: 24
                }

                ToolTip.text: modelData.text
                ToolTip.visible: hovered

                onClicked: {
                    switch (modelData.text) {
                        case "Help":
                            console.info("Opening Help...")
                            pageStack.replace(instructionsPage)
                            break
                        case "Home":
                            console.info("Going Home...")

                            pageStack.replace(mainMenuPage)
                            break
                        case "Reset":
                            console.info("Resetting Game...")
                            // Now properly connected to backend context property
                            backend.resetBoard()
                            break
                    }
                }
            }
        }
    }
}
