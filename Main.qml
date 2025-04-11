import QtQuick 2.15
import QtQuick.Controls 2.15
import org.kde.kirigami 2.15 as Kirigami

Kirigami.ApplicationWindow {
    id: root
    title: "Mancala Game"

    width: Screen.width
    height: Screen.height
    pageStack.initialPage: landingPage
    globalDrawer: Kirigami.GlobalDrawer {
        isMenu: true
        actions: [
            Kirigami.Action {
                text: i18n("Quit")
                icon.name: "application-exit-symbolic"
                shortcut: StandardKey.Quit
                onTriggered: Qt.quit()
            }
        ]
    }

    Component {
        id: landingPage

        Kirigami.Page {
            title: "Welcome to Mancala"
            Image {
                id: backgroundImg
                source: "qrc:/Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg"
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                opacity: 1.0
            }

            Rectangle {
                anchors.fill: parent
                color: "black"
                opacity: 0.1
            }

            Column {
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    verticalCenter: parent.verticalCenter
                }
                spacing: 20
                Text {
                    text: "Mancala"
                    font.pixelSize: 48
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Button {
                    id: aboutButton
                    text: "Play"
                    width: 150
                    height: 40
                    anchors.horizontalCenter: parent.horizontalCenter
                    onClicked: {
                        pageStack.replace(mainMenuPage)
                    }
                }
            }
        }
    }

    Component {
        id: bohenspielRules
        BohenspielRules{}
    }
    Component {
        id: owareRules
        OwareRules{}
    }
    Component{
        id:mainMenuPage
        MainMenu{}
    }
    Component{
        id:gamePage2
        GameBoardOware{}
    }
    Component{
        id:gamePage3
        GameBoardBohenspiel{}
    }
    Component{
        id:gameOver
        GameOverPage{}
    }

}
