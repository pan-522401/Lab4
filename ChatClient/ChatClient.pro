QT       += core gui network

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++11

TARGET = ChatClient
TEMPLATE = app

SOURCES += \
    chatclient.cpp \
    main.cpp \
    mainwindow.cpp

HEADERS += \
    chatclient.h \
    mainwindow.h

FORMS += \
    mainwindow.ui
