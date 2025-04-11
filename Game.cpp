/*
    SPDX-FileCopyrightText: 2024 João Gouveia <jtalonegouveia@gmail.com>

    SPDX-License-Identifier: GPL-3.0-or-later
*/

#include <Game.h>
#include <MankalaEngineWrappers.h>
#include <QObject>
#include <QVariantList>
#include <bohnenspielrules.h>
#include <iostream>
#include <mankalaengine.h>
#include <memory>
#include <moveselection.h>
#include <owarerules.h>
#include <rules.h>
#include <utility>

struct Game::GameImpl : public QObject {
    Q_OBJECT
public:
    // Allow non private member variables, since the whole class is private.
    // NOLINTBEGIN(misc-non-private-member-variables-in-classes)
    MankalaEngineWrappers::Player m_player;
    MankalaEngineWrappers::Opponent m_oppponent;
    MankalaEngineWrappers::Variant m_variant;

    MankalaEngine::Player _player;
    MankalaEngine::MankalaEngine _opponent =
        MankalaEngine::MankalaEngine(MankalaEngine::random);
    MankalaEngine::Board _board;
    std::unique_ptr<MankalaEngine::Rules> _rules;
    bool _playersTurn;
    // NOLINTEND(misc-non-private-member-variables-in-classes)

    void _opponentsTurn() {
        _playersTurn = true;
        MankalaEngine::Player opp = _player == MankalaEngine::player_1
                                        ? MankalaEngine::player_2
                                        : MankalaEngine::player_1;

        if (!_opponent.play(opp, *_rules, _board)) {
            Q_EMIT gameOver();
        } else if (_rules->isGameOver(_player, _board)) {
            _rules->finishGame(_player, _board);
            Q_EMIT gameOver();
        }

        Q_EMIT boardChanged();
    }

Q_SIGNALS:
    void boardChanged();
    void gameOver();
};

Game::Game() : _impl(new GameImpl()) {
    QObject::connect(_impl, &GameImpl::boardChanged, this,
                     &Game::onImplBoardChanged);
    QObject::connect(_impl, &GameImpl::gameOver, this, &Game::onImplGameOver);
}

QVariantList Game::board() const {
    QVariantList board(_impl->_board.holes.begin(), _impl->_board.holes.end());
    board.push_front(_impl->_board.stores.at(MankalaEngine::player_2));
    board.push_back(_impl->_board.stores.at(MankalaEngine::player_1));
    return board;
}

int Game::playerHoles() const { return _impl->_rules->player_holes(); }

MankalaEngineWrappers::Player Game::player() const { return _impl->m_player; }

void Game::setPlayer(MankalaEngineWrappers::Player player) {
    switch (_impl->m_player = player) {
    case MankalaEngineWrappers::PLAYER_1:
        _impl->_player = MankalaEngine::player_1;
        _impl->_playersTurn = true;
        break;
    case MankalaEngineWrappers::PLAYER_2:
        _impl->_player = MankalaEngine::player_2;
        _impl->_playersTurn = false;
        break;
    default:
        std::cerr << "Unexpected player value.\n";
        exit(1);
    }
}

MankalaEngineWrappers::Opponent Game::opponent() const {
    return _impl->m_oppponent;
}

void Game::setOpponent(MankalaEngineWrappers::Opponent opponent) {
    switch (_impl->m_oppponent = opponent) {
    case MankalaEngineWrappers::RANDOM:
        _impl->_opponent = MankalaEngine::MankalaEngine(MankalaEngine::random);
        break;
    case MankalaEngineWrappers::MINIMAX:
        _impl->_opponent = MankalaEngine::MankalaEngine(MankalaEngine::miniMax);
        break;
    case MankalaEngineWrappers::MTDF:
        _impl->_opponent = MankalaEngine::MankalaEngine(MankalaEngine::mtdf);
        break;
    default:
        std::cerr << "Unexpected opponent value.\n";
        exit(1);
    }
}

MankalaEngineWrappers::Variant Game::variant() const {
    return _impl->m_variant;
}

void Game::setVariant(MankalaEngineWrappers::Variant variant) {
    switch (_impl->m_variant = variant) {
    case MankalaEngineWrappers::BOHNENSPIEL:
        _impl->_rules = std::make_unique<MankalaEngine::BohnenspielRules>();
        _impl->_board = MankalaEngine::BohnenspielBoard();
        break;
    case MankalaEngineWrappers::OWARE:
        _impl->_rules = std::make_unique<MankalaEngine::OwareRules>();
        _impl->_board = MankalaEngine::OwareBoard();
        break;
    default:
        std::cerr << "Unexpected variant value.\n";
        exit(1);
    }
}

bool Game::isValidMove(int move) {
    return _impl->_rules->isValidMove(move, _impl->_player, _impl->_board);
}

MankalaEngineWrappers::GameResult Game::result() {
    MankalaEngine::Player opp = _impl->_player == MankalaEngine::player_1
                                    ? MankalaEngine::player_2
                                    : MankalaEngine::player_1;

    if (_impl->_board.stores.at(_impl->_player) ==
        _impl->_board.stores.at(opp)) {
        return MankalaEngineWrappers::GameResult::TIE;
    }
    if (_impl->_board.stores.at(_impl->_player) <
        _impl->_board.stores.at(opp)) {
        return MankalaEngineWrappers::GameResult::LOST;
    }
    return MankalaEngineWrappers::GameResult::WON;
}

void Game::play(int move) {
    if (!_impl->_playersTurn) {
        return;
    }

    _impl->_playersTurn = false;
    _impl->_rules->move(move, _impl->_player, _impl->_board);
    Q_EMIT boardChanged();
    _impl->_opponentsTurn();
}

void Game::reset() {
    _impl->_playersTurn = _impl->_player == MankalaEngine::player_1;
    switch (_impl->m_variant) {
    case MankalaEngineWrappers::BOHNENSPIEL:
        _impl->_board = MankalaEngine::BohnenspielBoard();
        break;
    case MankalaEngineWrappers::OWARE:
        _impl->_board = MankalaEngine::OwareBoard();
        break;
    default:
        std::cerr << "Unexpected variant value.\n";
        exit(1);
    }
    Q_EMIT boardChanged();
}

Game::Game(Game&& other) noexcept : _impl(std::move(other._impl)) {}

Game& Game::operator=(Game&& other) noexcept {
    std::swap(_impl, other._impl);
    return *this;
}

Game::~Game() { delete _impl; };

void Game::onImplBoardChanged() { Q_EMIT boardChanged(); }
void Game::onImplGameOver() { Q_EMIT gameOver(); }

#include "Game.moc"
