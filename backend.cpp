#include "backend.h"

Backend::Backend(QObject *parent)
    : QObject{parent}
{
    this->serialPort = new QSerialPort(this);
    this->buffer = new QByteArray();

    listPorts();

    this->serialPort->setPort(serialPortInfo->availablePorts()[0]);
    this->serialPort->setBaudRate(QSerialPort::Baud9600);
    this->serialPort->setDataBits(QSerialPort::Data8);
    this->serialPort->setParity(QSerialPort::NoParity);
    this->serialPort->setStopBits(QSerialPort::OneStop);

    if(!this->serialPort->open(QIODevice::ReadWrite))
        qDebug() << "Error with " << this->serialPort->portName() << ": connection not established.";
    else
        this->serialPort->open(QIODevice::ReadWrite);

    connect(this->serialPort,&QSerialPort::readyRead,this,&Backend::readData);
    connect(this,&Backend::lineReceived,this,&Backend::setLine);
}

Backend::~Backend()
{
    this->serialPort->close();
}

void Backend::listPorts()
{
    qDebug() << "=== Ports série disponibles ===";

    this->serialPortInfo = new QSerialPortInfo();
    const auto ports = serialPortInfo->availablePorts();

    for (const QSerialPortInfo &info : ports) {
        qDebug() << "Port:" << info.portName();
        qDebug() << "  Description:" << info.description();
        qDebug() << "  Fabricant:" << info.manufacturer();
        qDebug() << "  ID Vendeur:" << Qt::hex << info.vendorIdentifier();
        qDebug() << "  ID Produit:" << Qt::hex << info.productIdentifier();
        qDebug() << "  Numéro de série:" << info.serialNumber();
        qDebug() << "---";
    }
}

QString Backend::getLine()
{
    return line; // return data
}

void Backend::setLine(QString message)
{
    line = message;
    emit lineProcessed();
}

void Backend::readData()
{
    if(!this->serialPort->isOpen())
    {
        qDebug() << "Any port connected - impossible to get any data";
        return;
    }

    QByteArray newData = this->serialPort->readAll();
    buffer->append(newData);

    while(buffer->contains('\n')){
        int index = buffer->indexOf(('\n'));
        QByteArray line = buffer->left(index);
        buffer->remove(0,index+1);

        QString message = QString::fromUtf8(line).trimmed();
        qDebug() << "Ligne reçues:" << message;
        emit lineReceived(message);
    }
}
