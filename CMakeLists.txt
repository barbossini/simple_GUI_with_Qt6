cmake_minimum_required(VERSION 3.16)

project(QThread_tuto VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appQThread_tuto
    main.cpp
)

qt_add_qml_module(appQThread_tuto
    URI QThread_tuto
    QML_FILES
        Main.qml
        RESOURCES assets/image0.jpg assets/image1.jpg assets/image2.jpg assets/image3.jpg assets/image4.jpg assets/image5.jpg assets/image6.jpg assets/image7.jpg assets/image8.jpg assets/image9.jpg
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
)

include(GNUInstallDirs)
install(TARGETS appQThread_tuto
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
