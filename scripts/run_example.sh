#!/bin/bash
# Build and run OpenXLA hello world example

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
OPENXLA_DIR="${PROJECT_ROOT}/third_party/openxla"

echo "Building and running OpenXLA example..."
echo ""

cd "$OPENXLA_DIR"

# Build the example
bazel build -c opt --config=clang_local //examples:hello_xla

echo ""
echo "Running example..."
echo ""

# Run the example
./bazel-bin/examples/hello_xla
