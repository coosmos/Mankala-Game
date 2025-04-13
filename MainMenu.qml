import QtQuick 2.15
import QtQuick.Controls 2.15
import org.kde.kirigami 2.15 as Kirigami
import QtQuick.Layouts 1.15
import QtQuick.Controls.Material 2.15

Kirigami.Page {
    id: mainMenuPage
    title: "Mancala - Game Variants"

    // Background image same throughout the game
    Image {
        id: backgroundImg
        source: "qrc:/Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg"
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        opacity: 1.0
    }

    // Overlay for contrast
    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: 0.3
    }
    Button {
        id: closeButton
        anchors {
            right: parent.right
            top: parent.top
            margins: 20
        }
        width: 50
        height: 50
        icon.name: "window-close"
        onClicked: {
            Qt.quit()
        }
    }
    Rectangle {
        id: menuContainer
        width: Math.min(parent.width * 0.8, 600)
        height: content.height + 80
        anchors.centerIn: parent
        color: "#FFFFFF"
        opacity: 0.9
        radius: 15
        Item {
            anchors.fill: parent

            ColumnLayout {
                id: content
                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                    margins: 40
                }
                spacing: 25
                Label {
                    Layout.alignment: Qt.AlignHCenter
                    text: "Select Game Variant"
                    font.pixelSize: 24
                    font.bold: true
                    color: "black"
                }
                Flow {
                    id: variantFlow
                    anchors {
                        top: parent.top
                        left: parent.left
                        right: parent.right
                        margins: 40
                    }
                    spacing: 20
                    width: parent.width

                    Repeater {
                        id: variantRepeater
                        model: [                            //TODO: Description can be added.
                            { text: "Bohenspiel" },
                            { text: "Oware" },
                            { text: "Kalah" },
                            { text: "Palanghulli"}
                        ]

                        delegate: Kirigami.Card {
                            width: parent.width / 2 - 30 // Two cards per row with spacing
                            height: 160

                            actions: [
                                Kirigami.Action {
                                    text: qsTr("Play " + modelData.text)
                                    icon.name: modelData.icon
                                    onTriggered: {
                                        switch (modelData.text) {
                                        case "Bohenspiel":
                                            pageStack.replace(bohenspielRules)
                                            console.info("Bohenspiel selected")
                                            break
                                        case "Oware":
                                            pageStack.replace(owareRules)
                                            console.info("Oware selected")
                                            break
                                        case "Kalah":
                                            console.info("Kalah selected")
                                            // pageStack.replace(kalahRules) // Uncomment when ready
                                            break
                                        case "Palanghulli":
                                            console.info("Palanghulli selected")
                                            // pageStack.replace(palanghulliRules) // Uncomment when ready
                                            break
                                        }
                                    }
                                }
                            ]

                            banner {
                                source: "qrc:/Images/mancala_board.webp" //Placeholder for now. TODO: Need unique image for each variant
                                title: modelData.text
                                titleAlignment: Qt.AlignLeft | Qt.AlignBottom
                            }

                            contentItem: Label {
                                wrapMode: Text.WordWrap
                                text: modelData.description
                                font.pixelSize: 14
                                color: "black"
                            }
                        }
                    }
                }
            }

            // Game modes list
            Rectangle {
                id: gameModeList
                width: parent.width * 0.45
                height: gameModeColumn.height + 40
                color: "#ffffff"
                radius: 8
                visible: false
                border.color: "#dddddd"
                border.width: 1

                anchors {
                    right: parent.right
                    margins: 20
                }

                ColumnLayout {
                    id: gameModeColumn
                    anchors {
                        left: parent.left
                        right: parent.right
                        top: parent.top
                        margins: 20
                    }
                    spacing: 10

                    Repeater {
                        model: [
                            { text: "Human vs Human", icon: "user-others-symbolic" },
                            { text: "Human vs Random", icon: "user-others-symbolic" },
                            { text: "Human vs MinMax", icon: "games-solve" },
                            { text: "Human vs MCTS", icon: "games-difficult" }
                        ]

                        delegate: Button {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 40

                            background: Rectangle {
                                color: parent.hovered ? "#f0f0f0" : "#ffffff"
                                radius: 4
                                border.color: "#dddddd"
                                border.width: 1
                            }

                            contentItem: RowLayout {
                                spacing: 10
                                Kirigami.Icon {
                                    Layout.preferredWidth: 20
                                    Layout.preferredHeight: 20
                                    source: modelData.icon
                                }
                                Label {
                                    text: modelData.text
                                    font.pixelSize: 14
                                    color: "black"
                                }
                            }

                            onClicked: {
                                print("Selected game mode:", modelData.text)
                                //implementing the selected game mode not yet
                            }
                        }
                    }
                }
            }
        }

       // Click outside to close game modes to close the pop up
        MouseArea {
            anchors.fill: parent
            enabled: gameModeList.visible
            onClicked: {
                print("onClicked is triggered")
                if (!gameModeList.contains(Qt.point(mouseX, mouseY))) {
                    gameModeList.visible = false
                    for (let i = 0; i < variantRepeater.count; i++) {
                        variantRepeater.itemAt(i).isSelected = false
                    }
                }
            }
        }
    }
}
