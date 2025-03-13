#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QVector>

class Backend : public QObject
{
    Q_OBJECT
public:
    explicit Backend(QObject *parent = nullptr);

    Q_INVOKABLE int getStoneCount(int index) const;
    Q_INVOKABLE void makeMove(int index);
    Q_INVOKABLE void resetBoard();

signals:
    void boardUpdated();

private:
    QVector<int> board;

    void initializeBoard();
};

#endif // BACKEND_H
