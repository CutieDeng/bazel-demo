cmake_minimum_required(VERSION 3.18)
project(openxla_cmake_example VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Project options
option(OPENXLA_ROOT "Path to OpenXLA installation" "")
option(BUILD_SHARED_LIBS "Build shared libraries" ON)

# Set default OpenXLA paths
if(NOT OPENXLA_ROOT)
    set(OPENXLA_ROOT "${CMAKE_SOURCE_DIR}/third_party/openxla")
endif()

# Include custom cmake modules
list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")

# Find OpenXLA package
find_package(OpenXLA REQUIRED)

# Add source files
add_executable(${PROJECT_NAME}
    src/main.cpp
)

# Link OpenXLA libraries
target_link_libraries(${PROJECT_NAME}
    PRIVATE
        OpenXLA::xla
)

# Include directories
target_include_directories(${PROJECT_NAME}
    PRIVATE
        ${CMAKE_SOURCE_DIR}/src
        ${OPENXLA_INCLUDE_DIRS}
)

# Print configuration summary
message(STATUS "")
message(STATUS "=== Configuration Summary ===")
message(STATUS "Project: ${PROJECT_NAME} v${PROJECT_VERSION}")
message(STATUS "OpenXLA Root: ${OPENXLA_ROOT}")
message(STATUS "C++ Standard: ${CMAKE_CXX_STANDARD}")
message(STATUS "Build Type: ${CMAKE_BUILD_TYPE}")
message(STATUS "=============================")
message(STATUS "")
