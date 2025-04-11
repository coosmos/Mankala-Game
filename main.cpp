#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "Game.h"
#include "MankalaEngineWrappers.h"

void registerQmlTypes() {
    // Register the Game class
    qmlRegisterType<Game>("Game", 1, 0, "Game");

    // Register the namespace
    // Register the namespace
    qmlRegisterUncreatableMetaObject(
        MankalaEngineWrappers::staticMetaObject,
        "Game", 1, 0, "MankalaEngineWrappers",
        "Access to enums only"
        );

}

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // Register our custom types with QML
    registerQmlTypes();

    QQmlApplicationEngine engine;

    // Create a Game instance that QML can access
    Game gameInstance;
    gameInstance.setPlayer(MankalaEngineWrappers::PLAYER_1);
    gameInstance.setOpponent(MankalaEngineWrappers::RANDOM);
    gameInstance.setVariant(MankalaEngineWrappers::OWARE);

    engine.rootContext()->setContextProperty("gameBackend", &gameInstance);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("mancala-gui", "Main");

    return app.exec();
}
