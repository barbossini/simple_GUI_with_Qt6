#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QThread>
#include <QDebug>
#include <QtSerialPort>

class Backend : public QObject
{
    Q_OBJECT

    Q_PROPERTY(QString line READ getLine NOTIFY lineProcessed)
private :
    QSerialPort* serialPort;
    QSerialPortInfo* serialPortInfo;
    QByteArray *buffer;
    QString line;
public:
    explicit Backend(QObject *parent = nullptr);
    ~Backend();
    void listPorts();
    QString getLine();
    void setLine(QString message);
public slots:
    void readData();


signals:
    void lineReceived(QString msg);
    void lineProcessed();
};

#endif // BACKEND_H
