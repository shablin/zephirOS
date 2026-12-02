#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
	//qputenv("QT_QPA_PLATFORM", "wayland");
	
	QGuiApplication app(argc, argv);
	app.setApplicationName("zepsh");
	app.setDesktopFileName("zepsh");

	QQmlApplicationEngine engine;
	const QUrl url(QStringLiteral("qrc:/qml/Main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl)
    {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}