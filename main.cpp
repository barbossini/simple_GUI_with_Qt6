#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QThread>
#include <QDebug>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    // plugin dynamique cote QML
    engine.addImportPath(QString("%1/modules").arg(QGuiApplication::applicationDirPath()));
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("QThread_tuto", "Main");
    // link dynamique
    // Dynamique cote C++
    //     .dll liees a l exe
    //         resolues au lancement
    return app.exec();
}
