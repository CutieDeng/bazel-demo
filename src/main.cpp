/**
 * OpenXLA CMake Example
 *
 * This is a minimal example demonstrating how to use OpenXLA
 * libraries in a CMake-based project.
 */

#include <iostream>

// Uncomment these includes when OpenXLA is properly built and linked
// #include "xla/client/xla_builder.h"
// #include "xla/client/client_library.h"
// #include "xla/literal.h"
// #include "xla/shape_util.h"

int main(int argc, char* argv[]) {
    std::cout << "OpenXLA CMake Example" << std::endl;
    std::cout << "=====================" << std::endl;

    // Example: Using XLA to build a simple computation
    // This is a placeholder - uncomment when OpenXLA is built

    /*
    // Create an XLA builder
    xla::XlaBuilder builder("simple_computation");

    // Build a simple computation: (a + b) * c
    auto a = xla::Parameter(&builder, 0, xla::ShapeUtil::MakeShape(xla::F32, {}), "a");
    auto b = xla::Parameter(&builder, 1, xla::ShapeUtil::MakeShape(xla::F32, {}), "b");
    auto c = xla::Parameter(&builder, 2, xla::ShapeUtil::MakeShape(xla::F32, {}), "c");

    auto sum = xla::Add(a, b);
    auto result = xla::Mul(sum, c);

    std::cout << "XLA computation built successfully!" << std::endl;
    */

    std::cout << "\nTo use OpenXLA:" << std::endl;
    std::cout << "1. Build OpenXLA with Bazel (see scripts/build_openxla.sh)" << std::endl;
    std::cout << "2. Set OPENXLA_ROOT to point to your OpenXLA directory" << std::endl;
    std::cout << "3. Uncomment the XLA includes and code above" << std::endl;

    return 0;
}
