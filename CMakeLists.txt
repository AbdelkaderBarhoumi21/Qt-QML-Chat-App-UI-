cmake_minimum_required(VERSION 3.16)

project(ChatApp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)


qt_add_executable(appChatApp
    main.cpp
)

qt_add_qml_module(appChatApp
    URI ChatApp
    VERSION 1.0
    QML_FILES
        Main.qml
        RESOURCES send.svg
        QML_FILES Components/GradientBackground.qml
        QML_FILES Components/Backend.qml
        QML_FILES Components/ChatList.qml
        QML_FILES
        QML_FILES Components/ChatHeader.qml
        QML_FILES Components/ChatFooter.qml
        QML_FILES Components/ChatBubble.qml
        QML_FILES Components/ChatFlickable.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appChatApp PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appChatApp
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appChatApp
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appChatApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
