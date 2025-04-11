/*
    SPDX-FileCopyrightText: 2024 João Gouveia <jtalonegouveia@gmail.com>

    SPDX-License-Identifier: GPL-3.0-or-later
*/

#include <MankalaEngineWrappers.h>
#include <QList>
#include <QObject>
#include <QVariantList>
#include <mankalaengine.h>
#include <memory>
#include <moveselection.h>
#include <rules.h>

class Game : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList board READ board NOTIFY boardChanged)
    Q_PROPERTY(int playerHoles READ playerHoles CONSTANT)
    Q_PROPERTY(MankalaEngineWrappers::Player player READ player WRITE setPlayer
                   REQUIRED)
    Q_PROPERTY(MankalaEngineWrappers::Opponent opponent READ opponent WRITE
                   setOpponent REQUIRED)
    Q_PROPERTY(MankalaEngineWrappers::Variant variant READ variant WRITE
                   setVariant REQUIRED)
    QML_ELEMENT

    struct GameImpl;
    GameImpl* _impl;

public:
    Game();

    QVariantList board() const;

    int playerHoles() const;

    MankalaEngineWrappers::Player player() const;
    void setPlayer(MankalaEngineWrappers::Player player);

    MankalaEngineWrappers::Opponent opponent() const;
    void setOpponent(MankalaEngineWrappers::Opponent opponent);

    MankalaEngineWrappers::Variant variant() const;
    void setVariant(MankalaEngineWrappers::Variant variant);

    Q_INVOKABLE bool isValidMove(int move);
    Q_INVOKABLE MankalaEngineWrappers::GameResult result();
    Q_INVOKABLE void play(int move);
    Q_INVOKABLE void reset();

    Game(Game&& other) noexcept;

    Game& operator=(Game&& other) noexcept;

    ~Game();

Q_SIGNALS:
    void boardChanged();
    void gameOver();

private Q_SLOTS:
    void onImplBoardChanged();
    void onImplGameOver();
};
