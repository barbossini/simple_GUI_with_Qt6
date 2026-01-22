#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QThread>
#include <QDebug>
#include "worker.h"
void example1_single_thread();

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("QThread_tuto", "Main");

    example1_single_thread();

    return app.exec();
}

void example1_single_thread(){
    qDebug() << "\n==================";
    qDebug() << "Example 1 : my first thread";
    qDebug() << "Main thread : "<< QThread::currentThread();
    qDebug() << "\n==================";

    // 1. Create the thread
    QThread* thread = new QThread;

    // 2.  Create the worker
    Worker* worker =new Worker;

    //3. Move worker into thread
    worker->moveToThread(thread);

    //4. Connect : when the thread starts, launch the work
    QObject::connect(thread,&QThread::started,
                    worker, &Worker::doWork);

    //5. Connect : when the work is done, stop the thread
    QObject::connect(worker,&Worker::workFinished,
                    thread,&QThread::quit);

    //6. Auto clean
    QObject::connect(thread,&QThread::finished,
                    worker,&QObject::deleteLater);
    QObject::connect(thread,&QThread::finished,
                    thread,&QObject::deleteLater);

    //7. Start the thread !
    thread->start();
    qDebug() << "Thread is started, main loop continue...";

    // Wait the thread has finished the work process
    thread->wait();
    qDebug() << "Thread finished,clean done";
}
