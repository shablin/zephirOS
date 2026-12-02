cmake_minimum_required(VERSION 3.16)
project(zepsh VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Gui)

qt_add_executable(zepsh
	src/main.cpp
)

qt_add_resources(zepsh "app_resources"
    PREFIX "/"
    FILES
        qml/Main.qml
)

target_link_libraries(zepsh PRIVATE
	Qt6::Quick
	Qt6::Gui
)
