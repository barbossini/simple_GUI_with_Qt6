#ifndef WORKER_H
#define WORKER_H

#include <QObject>
#include <QThread>
#include <QDebug>
class Worker : public QObject
{
    Q_OBJECT
public:
    explicit Worker(QObject *parent = nullptr);
    ~Worker(void);
    void doWork(){
        qDebug() << "\n=== Example 1 :: worker ===";
        qDebug() << "I am working in the thread now :" << QThread::currentThread();

        // Faire quelque chose de simple
        for (int i = 1; i <= 5; i++) {
            qDebug() << "Step " << i << "/ 5";
            QThread::msleep(300); // Attendre 300ms
        }

        qDebug() << "Work done !";
        emit workFinished();
    }

signals:
    void workFinished();
};

#endif // WORKER_H
