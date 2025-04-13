cmake_minimum_required(VERSION 3.16)

project(mancala-gui VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
find_package(MankalaEngine REQUIRED)
find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(KF6Kirigami2 REQUIRED)
qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appmancala-gui
    main.cpp
)

qt_add_qml_module(appmancala-gui
    URI mancala-gui
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES AboutPage.qml
        QML_FILES MainMenu.qml
        RESOURCES Resources.qrc
        RESOURCES
        QML_FILES
        SOURCES Game.h Game.cpp MankalaEngineWrappers.h
        QML_FILES BohenspielRules.qml
        QML_FILES OwareRules.qml
        QML_FILES GameBoardOware.qml
        QML_FILES GameBoardBohenspiel.qml
        QML_FILES GameOverPage.qml

)
qt_add_resources(appmancala-gui
    PREFIX "/"
    FILES Images/rachel-kelli-n7MMvJFAp8Q-unsplash.jpg
    FILES Images/mancala_board.webp

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appmancala-gui PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appmancala-gui
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appmancala-gui
    PRIVATE Qt6::Quick
     MankalaEngine::MankalaEngine
)

include(GNUInstallDirs)
install(TARGETS appmancala-gui
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
