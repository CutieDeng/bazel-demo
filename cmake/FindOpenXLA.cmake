# FindOpenXLA.cmake
# ------------------
# Find OpenXLA libraries built with Bazel
#
# This module defines:
#   OPENXLA_FOUND        - True if OpenXLA was found
#   OPENXLA_INCLUDE_DIRS - Include directories for OpenXLA
#   OPENXLA_LIBRARIES    - Libraries to link against
#   OpenXLA::xla         - Imported target for XLA library
#
# Usage:
#   find_package(OpenXLA REQUIRED)
#   target_link_libraries(your_target OpenXLA::xla)

# Allow user to specify OpenXLA root
if(NOT OPENXLA_ROOT)
    set(OPENXLA_ROOT "${CMAKE_SOURCE_DIR}/third_party/openxla")
endif()

# Find include directories
find_path(OPENXLA_INCLUDE_DIR
    NAMES xla/xla.pb.h xla/client/xla_builder.h
    PATHS
        ${OPENXLA_ROOT}
        ${OPENXLA_ROOT}/include
        ${OPENXLA_ROOT}/bazel-bin
        ${OPENXLA_ROOT}/bazel-out
    PATH_SUFFIXES
        include
        xla
    NO_DEFAULT_PATH
)

# Bazel output directories to search for libraries
set(_BAZEL_OUT_PATHS
    ${OPENXLA_ROOT}/bazel-bin
    ${OPENXLA_ROOT}/bazel-out/k8-opt/bin
    ${OPENXLA_ROOT}/bazel-out/darwin-opt/bin
    ${OPENXLA_ROOT}/bazel-out/darwin_arm64-opt/bin
    ${OPENXLA_ROOT}/lib
    ${OPENXLA_ROOT}/lib64
)

# Find XLA client library
find_library(OPENXLA_XLA_CLIENT_LIBRARY
    NAMES xla_client libxla_client
    PATHS ${_BAZEL_OUT_PATHS}
    PATH_SUFFIXES xla/client xla
    NO_DEFAULT_PATH
)

# Find XLA library (main library)
find_library(OPENXLA_XLA_LIBRARY
    NAMES xla libxla
    PATHS ${_BAZEL_OUT_PATHS}
    PATH_SUFFIXES xla
    NO_DEFAULT_PATH
)

# Find HLO library
find_library(OPENXLA_HLO_LIBRARY
    NAMES hlo libhlo
    PATHS ${_BAZEL_OUT_PATHS}
    PATH_SUFFIXES xla/hlo xla
    NO_DEFAULT_PATH
)

# Find PJRT library (Pluggable JAX Runtime)
find_library(OPENXLA_PJRT_LIBRARY
    NAMES pjrt libpjrt pjrt_c_api_client
    PATHS ${_BAZEL_OUT_PATHS}
    PATH_SUFFIXES xla/pjrt xla/pjrt/c
    NO_DEFAULT_PATH
)

# Collect all found libraries
set(OPENXLA_LIBRARIES "")
if(OPENXLA_XLA_CLIENT_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_XLA_CLIENT_LIBRARY})
endif()
if(OPENXLA_XLA_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_XLA_LIBRARY})
endif()
if(OPENXLA_HLO_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_HLO_LIBRARY})
endif()
if(OPENXLA_PJRT_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_PJRT_LIBRARY})
endif()

# Set include directories
set(OPENXLA_INCLUDE_DIRS
    ${OPENXLA_ROOT}
    ${OPENXLA_ROOT}/bazel-xla
    ${OPENXLA_ROOT}/bazel-bin
    ${OPENXLA_INCLUDE_DIR}
)
list(REMOVE_DUPLICATES OPENXLA_INCLUDE_DIRS)

# Handle REQUIRED and QUIET arguments
include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(OpenXLA
    REQUIRED_VARS
        OPENXLA_ROOT
    FAIL_MESSAGE
        "Could not find OpenXLA. Please set OPENXLA_ROOT to the OpenXLA installation directory."
)

# Create imported targets
if(OPENXLA_FOUND)
    if(NOT TARGET OpenXLA::xla)
        add_library(OpenXLA::xla INTERFACE IMPORTED)
        set_target_properties(OpenXLA::xla PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${OPENXLA_INCLUDE_DIRS}"
            INTERFACE_LINK_LIBRARIES "${OPENXLA_LIBRARIES}"
        )
    endif()

    # Mark variables as advanced
    mark_as_advanced(
        OPENXLA_INCLUDE_DIR
        OPENXLA_XLA_LIBRARY
        OPENXLA_XLA_CLIENT_LIBRARY
        OPENXLA_HLO_LIBRARY
        OPENXLA_PJRT_LIBRARY
    )
endif()

# Debug output
if(OPENXLA_FOUND)
    message(STATUS "Found OpenXLA:")
    message(STATUS "  Include dirs: ${OPENXLA_INCLUDE_DIRS}")
    message(STATUS "  Libraries: ${OPENXLA_LIBRARIES}")
endif()
