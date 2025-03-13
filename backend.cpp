#include "backend.h"
#include <QDebug>

Backend::Backend(QObject *parent) : QObject(parent) {
    initializeBoard();
}

void Backend::initializeBoard() {
    board = QVector<int>(12, 4); // 12 pits, each with 4 stones
}

int Backend::getStoneCount(int index) const {
    if (index < 0 || index >= board.size()) {
        return 0;
    }
    return board[index];
}

void Backend::makeMove(int index) {
    if (index < 0 || index >= board.size()) {
        return;
    }

    // Determine which row the selected pit is in
    bool isTopRow = (index < 6);
    int startIdx = isTopRow ? 0 : 6;
    int endIdx = isTopRow ? 5 : 11;

    // Clear the selected pit
    board[index] = 0;

    // Increment all other pits in the same row
    for (int i = startIdx; i <= endIdx; i++) {
        if (i != index) {
            board[i]++;
        }
    }

    qDebug() << "Move made from pit:" << index;
    qDebug() << "New board state:" << board;

    // Emit signal to notify QML that the board has been updated
    emit boardUpdated();
}

void Backend::resetBoard() {
    initializeBoard();
    emit boardUpdated(); // Emit signal to notify QML
}
