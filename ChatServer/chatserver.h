#ifndef CHATSERVER_H
#define CHATSERVER_H

#include <QTcpServer>
#include <QObject>
#include <QVector>
#include <QJsonObject>
#include "serverworker.h"

class ChatServer : public QTcpServer
{
    Q_OBJECT
public:
    explicit ChatServer(QObject *parent = nullptr);

protected:
    void incomingConnection(qintptr socketDescriptor) override;

signals:
    void logMessage(const QString &msg);

public slots:
    void stopServer();
    void jsonReceived(ServerWorker *sender, const QJsonObject &docObj);
    void broadcast(const QJsonObject &message, ServerWorker *exclude);
    void userDisconnected(ServerWorker *sender);

private:
    QVector<ServerWorker *> m_clients;
};

#endif // CHATSERVER_H
