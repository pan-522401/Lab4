QT       += core gui network

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++11

TARGET = ChatServer
TEMPLATE = app

SOURCES += \
    chatserver.cpp \
    main.cpp \
    mainwindow.cpp \
    serverworker.cpp

HEADERS += \
    chatserver.h \
    mainwindow.h \
    serverworker.h

FORMS += \
    mainwindow.ui
