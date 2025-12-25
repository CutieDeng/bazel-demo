# FindOpenXLA.cmake
# ------------------
# Find OpenXLA libraries built with Bazel
#
# This module defines:
#   OPENXLA_FOUND        - True if OpenXLA was found
#   OPENXLA_INCLUDE_DIRS - Include directories for OpenXLA
#   OPENXLA_LIBRARIES    - Libraries to link against
#   OpenXLA::xla         - Imported target for XLA library

# Allow user to specify OpenXLA root
if(NOT OPENXLA_ROOT)
    set(OPENXLA_ROOT "${CMAKE_SOURCE_DIR}/third_party/openxla")
endif()

# Get bazel execroot path (contains source and external deps)
set(BAZEL_EXECROOT "${OPENXLA_ROOT}/bazel-openxla")
set(BAZEL_BIN "${OPENXLA_ROOT}/bazel-bin")

# Bazel output directories to search for libraries
set(_BAZEL_LIB_PATHS
    ${BAZEL_BIN}
    ${BAZEL_BIN}/xla
    ${BAZEL_BIN}/xla/hlo/builder
)

# Find XLA libraries
find_library(OPENXLA_LITERAL_LIBRARY
    NAMES literal libliteral
    PATHS ${_BAZEL_LIB_PATHS}
    NO_DEFAULT_PATH
)

find_library(OPENXLA_SHAPE_UTIL_LIBRARY
    NAMES shape_util libshape_util
    PATHS ${_BAZEL_LIB_PATHS}
    NO_DEFAULT_PATH
)

find_library(OPENXLA_XLA_BUILDER_LIBRARY
    NAMES xla_builder libxla_builder
    PATHS ${_BAZEL_LIB_PATHS}
    NO_DEFAULT_PATH
)

# Collect all found libraries
set(OPENXLA_LIBRARIES "")
if(OPENXLA_LITERAL_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_LITERAL_LIBRARY})
endif()
if(OPENXLA_SHAPE_UTIL_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_SHAPE_UTIL_LIBRARY})
endif()
if(OPENXLA_XLA_BUILDER_LIBRARY)
    list(APPEND OPENXLA_LIBRARIES ${OPENXLA_XLA_BUILDER_LIBRARY})
endif()

# Set include directories
# The bazel execroot contains:
# - XLA sources
# - external/com_google_absl (Abseil)
# - external/com_google_protobuf (Protobuf)
# - external/tsl (TensorFlow Serving Library)
# - external/eigen_archive (Eigen)
# - external/ml_dtypes_py (ML Dtypes)
set(OPENXLA_INCLUDE_DIRS
    ${OPENXLA_ROOT}
    ${BAZEL_EXECROOT}
    ${BAZEL_BIN}
    ${BAZEL_EXECROOT}/external/com_google_absl
    ${BAZEL_EXECROOT}/external/com_google_protobuf/src
    ${BAZEL_EXECROOT}/external/tsl
    ${BAZEL_EXECROOT}/external/eigen_archive
    ${BAZEL_EXECROOT}/external/ml_dtypes_py
    ${BAZEL_BIN}/external/com_google_protobuf
    ${BAZEL_BIN}/external/tsl
)

# Handle REQUIRED and QUIET arguments
include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(OpenXLA
    REQUIRED_VARS
        OPENXLA_ROOT
        BAZEL_EXECROOT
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

    mark_as_advanced(
        OPENXLA_LITERAL_LIBRARY
        OPENXLA_SHAPE_UTIL_LIBRARY
        OPENXLA_XLA_BUILDER_LIBRARY
    )
endif()

# Debug output
if(OPENXLA_FOUND)
    message(STATUS "Found OpenXLA:")
    message(STATUS "  Root: ${OPENXLA_ROOT}")
    message(STATUS "  Include dirs: ${OPENXLA_INCLUDE_DIRS}")
    message(STATUS "  Libraries: ${OPENXLA_LIBRARIES}")
endif()
