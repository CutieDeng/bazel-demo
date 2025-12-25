# OpenXLA CMake Tutorial

本项目演示如何在基于 CMake 的项目中集成 OpenXLA 库。

## 项目结构

```
.
├── CMakeLists.txt              # CMake 主配置文件
├── cmake/
│   └── FindOpenXLA.cmake       # OpenXLA CMake 查找模块
├── scripts/
│   ├── build_openxla.sh        # OpenXLA 构建脚本
│   └── run_example.sh          # 运行示例脚本
├── src/
│   └── main.cpp                # CMake 项目示例代码
└── third_party/
    └── openxla/                # OpenXLA 源码
        └── examples/
            ├── BUILD           # Bazel 构建文件
            └── hello_xla.cc    # XLA 示例代码
```

## 前提条件

- Bazel >= 6.0 (推荐使用 bazelisk)
- Python >= 3.8
- C++17 兼容编译器
- CMake >= 3.18 (可选，用于 CMake 集成)

## 快速开始

### 1. 克隆并构建 OpenXLA

```bash
./scripts/build_openxla.sh
```

### 2. 运行 Hello World 示例

```bash
./scripts/run_example.sh
```

或手动运行：

```bash
cd third_party/openxla
bazel build -c opt --config=clang_local //examples:hello_xla
./bazel-bin/examples/hello_xla
```

### 输出示例

```
OpenXLA Hello World
===================

Created XLA Shape:
  Type: F32 (float32)
  Dimensions: [2, 3]
  Rank: 2
  Element count: 6

Created XLA Literal (2x3 matrix):
  Data: [[1, 2, 3], [4, 5, 6]]

Created Scalar Shape:
  Type: F64 (float64)
  Is scalar: yes

OpenXLA integration successful!
```

## 集成方式

### 方式一：使用 Bazel 构建 XLA 代码（推荐）

由于 XLA 有复杂的依赖关系，推荐的方式是：
1. 将 XLA 相关代码放在 `third_party/openxla/examples/` 目录
2. 使用 Bazel 构建这些代码
3. 在 CMake 项目中调用或链接生成的二进制文件

示例 BUILD 文件：
```python
load("//xla/tsl/platform:rules_cc.bzl", "cc_binary")

cc_binary(
    name = "hello_xla",
    srcs = ["hello_xla.cc"],
    deps = [
        "//xla:shape_util",
        "//xla:literal",
        "//xla:literal_util",
    ],
)
```

### 方式二：CMake 集成（高级）

项目提供了 `FindOpenXLA.cmake` 模块，可以在 CMake 中查找 Bazel 构建的 XLA 库：

```cmake
list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")
find_package(OpenXLA REQUIRED)

target_link_libraries(your_target
    PRIVATE
        OpenXLA::xla
)
```

**注意**：由于 XLA 的静态库有大量内部依赖，完整的 CMake 链接需要手动添加所有依赖库，这通常很复杂。推荐使用方式一。

## 常用 Bazel 命令

```bash
# 构建特定目标
bazel build -c opt --config=clang_local //xla:shape_util

# 构建并运行测试
bazel test -c opt --config=clang_local //xla:shape_util_test

# 清理构建
bazel clean
```

## 注意事项

- OpenXLA 使用 Bazel 构建系统，它会自动管理所有依赖（absl、protobuf、Eigen 等）
- 在 macOS ARM64 上，使用 `--config=clang_local` 配置
- 首次构建可能需要较长时间，因为需要下载和编译依赖
