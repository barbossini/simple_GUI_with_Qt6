#include "worker.h"


Worker::Worker(QObject *parent)
    : QObject{parent}
{
            qDebug()<<"Worker has been created !";
}
    Worker::~Worker(void)
{
        qDebug()<<"Worker is been destructed !";
}
