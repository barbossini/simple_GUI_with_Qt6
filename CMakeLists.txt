cmake_minimum_required(VERSION 3.16)

project(QThread_tuto VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appQThread_tuto
    main.cpp
)

add_subdirectory(myStyle)

qt_add_qml_module(appQThread_tuto
    URI QThread_tuto
    QML_FILES
        Main.qml
        MyButton.qml
        controls/Button.qml
)



# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appQThread_tuto PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appQThread_tuto
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appQThread_tuto
    PRIVATE Qt6::Quick
    PRIVATE Qt6::QuickControls2
)

qt_add_resources(appQThread_tuto
    PREFIX "/"
    FILES
        qtquickcontrols2.conf
)

include(GNUInstallDirs)
install(TARGETS appQThread_tuto
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
