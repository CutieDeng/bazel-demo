#!/bin/bash
# Build OpenXLA with Bazel
#
# This script clones and builds OpenXLA, generating shared libraries
# that can be used by the CMake project.
#
# Prerequisites:
# - Bazel (version 6.x or higher recommended)
# - Python 3.8+
# - Git

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
THIRD_PARTY_DIR="${PROJECT_ROOT}/third_party"
OPENXLA_DIR="${THIRD_PARTY_DIR}/openxla"

# Bazel build options
BAZEL_BUILD_OPTS=(
    "-c" "opt"
    "--cxxopt=-std=c++17"
    "--config=clang_local"
)

# Platform-specific settings
if [[ "$(uname)" == "Darwin" ]]; then
    echo "Building on macOS..."
    if [[ "$(uname -m)" == "arm64" ]]; then
        BAZEL_BUILD_OPTS+=("--cpu=darwin_arm64")
    fi
elif [[ "$(uname)" == "Linux" ]]; then
    echo "Building on Linux..."
fi

# Clone OpenXLA if not exists
clone_openxla() {
    if [[ ! -d "$OPENXLA_DIR" ]]; then
        echo "Cloning OpenXLA repository..."
        mkdir -p "$THIRD_PARTY_DIR"
        git clone https://github.com/openxla/xla.git "$OPENXLA_DIR"
        cd "$OPENXLA_DIR"
        # Optionally checkout a specific version
        # git checkout <tag_or_commit>
    else
        echo "OpenXLA directory already exists at $OPENXLA_DIR"
        cd "$OPENXLA_DIR"
        echo "Updating repository..."
        git pull || true
    fi
}

# Build XLA libraries with Bazel
build_xla() {
    echo "Building XLA with Bazel..."
    cd "$OPENXLA_DIR"

    # Build main XLA targets
    bazel build "${BAZEL_BUILD_OPTS[@]}" \
        //xla/... \
        //xla/client:xla_builder \
        //xla/client:client_library \
        //xla/pjrt:pjrt_client \
        //xla/pjrt/c:pjrt_c_api_client \
        2>&1 | tee "${PROJECT_ROOT}/bazel_build.log"

    echo "XLA build completed!"
}

# Build shared libraries (optional, for easier CMake integration)
build_shared_libs() {
    echo "Building shared libraries..."
    cd "$OPENXLA_DIR"

    # Note: XLA primarily produces static libraries
    # For shared library support, you may need to modify BUILD files
    # or use a different build configuration

    # Example: Build with shared library support
    # bazel build "${BAZEL_BUILD_OPTS[@]}" \
    #     --linkopt=-shared \
    #     //xla/client:xla_client_so

    echo "Note: XLA typically produces static libraries."
    echo "You may need to modify BUILD files for shared library support."
}

# Print build information
print_info() {
    echo ""
    echo "=========================================="
    echo "OpenXLA Build Complete"
    echo "=========================================="
    echo "OpenXLA Directory: $OPENXLA_DIR"
    echo ""
    echo "To use with CMake:"
    echo "  mkdir build && cd build"
    echo "  cmake -DOPENXLA_ROOT=$OPENXLA_DIR .."
    echo "  make"
    echo ""
    echo "Bazel output directory:"
    echo "  $OPENXLA_DIR/bazel-bin"
    echo ""
    echo "Include directories:"
    echo "  $OPENXLA_DIR"
    echo "  $OPENXLA_DIR/bazel-xla"
    echo "  $OPENXLA_DIR/bazel-bin"
    echo "=========================================="
}

# Main execution
main() {
    echo "OpenXLA Build Script"
    echo "===================="
    echo ""

    # Check for Bazel
    if ! command -v bazel &> /dev/null; then
        echo "Error: Bazel is not installed."
        echo "Please install Bazel: https://bazel.build/install"
        exit 1
    fi

    echo "Bazel version: $(bazel --version)"
    echo ""

    clone_openxla
    build_xla
    print_info
}

# Run main function
main "$@"
