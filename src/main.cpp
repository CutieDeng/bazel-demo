/**
 * OpenXLA CMake Example - Hello World
 *
 * This demonstrates that OpenXLA headers can be found and
 * basic XLA types can be used in a CMake project.
 */

#include <iostream>
#include <vector>

// Include XLA headers
#include "xla/shape.h"
#include "xla/shape_util.h"
#include "xla/xla_data.pb.h"

int main() {
    std::cout << "OpenXLA CMake Example - Hello World" << std::endl;
    std::cout << "====================================" << std::endl;
    std::cout << std::endl;

    // Create a simple XLA shape: a 2x3 matrix of floats
    xla::Shape matrix_shape = xla::ShapeUtil::MakeShape(xla::F32, {2, 3});

    std::cout << "Created XLA Shape:" << std::endl;
    std::cout << "  Type: F32 (float32)" << std::endl;
    std::cout << "  Dimensions: [2, 3]" << std::endl;
    std::cout << "  Rank: " << matrix_shape.dimensions_size() << std::endl;
    std::cout << "  Element count: " << xla::ShapeUtil::ElementsIn(matrix_shape) << std::endl;
    std::cout << std::endl;

    // Create a scalar shape
    xla::Shape scalar_shape = xla::ShapeUtil::MakeShape(xla::F64, {});
    std::cout << "Created Scalar Shape:" << std::endl;
    std::cout << "  Type: F64 (float64)" << std::endl;
    std::cout << "  Is scalar: " << (xla::ShapeUtil::IsScalar(scalar_shape) ? "yes" : "no") << std::endl;
    std::cout << std::endl;

    // Create a tuple shape
    xla::Shape tuple_shape = xla::ShapeUtil::MakeTupleShape({matrix_shape, scalar_shape});
    std::cout << "Created Tuple Shape with 2 elements" << std::endl;
    std::cout << "  Is tuple: " << (tuple_shape.IsTuple() ? "yes" : "no") << std::endl;
    std::cout << std::endl;

    std::cout << "OpenXLA integration with CMake successful!" << std::endl;

    return 0;
}
