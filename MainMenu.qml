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
                Repeater {
                    id: variantRepeater
                    model: [
                        { text: "Bohenspiel", icon: "games-config-custom" },
                        { text: "Oware", icon: "games-highscores" },
                        { text: "Kalah", icon: "games-difficult" },
                        { text: "Palanghulli", icon: "games-hint" }
                    ]

                    delegate: Button {
                        id: variantButton
                        Layout.fillWidth: true
                        Layout.preferredHeight: 60
                        property bool isSelected: false

                        background: Rectangle {
                            color: parent.hovered || parent.isSelected ? "#f0f0f0" : "#ffffff"
                            radius: 8
                            border.color: parent.isSelected ? Material.accent : "#dddddd"
                            border.width: parent.isSelected ? 2 : 1
                        }

                        contentItem: RowLayout {
                            spacing: 15
                            Kirigami.Icon {
                                Layout.preferredWidth: 24
                                Layout.preferredHeight: 24
                                source: modelData.icon
                            }
                            Label {
                                text: modelData.text
                                font.pixelSize: 16
                                color: "black"
                            }
                            Item { Layout.fillWidth: true }
                            Kirigami.Icon {
                                Layout.preferredWidth: 16
                                Layout.preferredHeight: 16
                                source: "go-next"
                                visible: !parent.parent.isSelected
                            }
                        }

                        onClicked: {
                            // Deselect all other buttons and so that particular button  is only selected after
                            for (let i = 0; i < variantRepeater.count; i++) {
                                variantRepeater.itemAt(i).isSelected = false
                            }
                            isSelected = true
                            switch(modelData.text){
                            case "Bohenspiel":
                                 pageStack.replace(bohenspielRules)
                                console.info("variant Bohenspiel selected");
                                break;
                            case "Oware":
                                  pageStack.replace(owareRules); // Replace with actual path
                                 break;
                            case "Kalah":
                                        // pageStack.replace("qrc:/KalahRules.qml"); // Uncomment when ready
                                 console.log("Kalah rules page not yet implemented");
                                 break;
                             case "Palanghulli":
                                        // pageStack.replace("qrc:/PalanghulliRules.qml"); // Uncomment when ready
                                console.log("Palanghulli rules page not yet implemented");
                                break;
                            }

                            // gameModeList.visible = true
                            // gameModeList.y = y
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
