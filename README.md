# OpenXLA CMake Tutorial

本项目演示如何在基于CMake的项目中集成OpenXLA库。

## 项目结构

```
.
├── CMakeLists.txt          # 主CMake配置文件
├── cmake/
│   └── FindOpenXLA.cmake   # OpenXLA查找模块
├── scripts/
│   └── build_openxla.sh    # OpenXLA构建脚本
├── src/
│   └── main.cpp            # 示例代码
└── third_party/
    └── openxla/            # OpenXLA源码(构建后生成)
```

## 前提条件

- CMake >= 3.18
- Bazel >= 6.0
- Python >= 3.8
- C++17 兼容编译器

## 使用步骤

### 1. 构建 OpenXLA

```bash
# 运行构建脚本
./scripts/build_openxla.sh
```

此脚本会：
- 克隆 OpenXLA 仓库到 `third_party/openxla`
- 使用 Bazel 编译 XLA 库

### 2. 构建本项目

```bash
mkdir build && cd build
cmake -DOPENXLA_ROOT=../third_party/openxla ..
make
```

### 3. 运行示例

```bash
./openxla_cmake_example
```

## CMake 配置选项

| 选项 | 说明 | 默认值 |
|------|------|--------|
| `OPENXLA_ROOT` | OpenXLA 安装路径 | `third_party/openxla` |
| `BUILD_SHARED_LIBS` | 构建共享库 | `ON` |

## 在你的项目中使用

1. 复制 `cmake/FindOpenXLA.cmake` 到你的项目
2. 在 `CMakeLists.txt` 中添加：

```cmake
list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")
find_package(OpenXLA REQUIRED)

target_link_libraries(your_target
    PRIVATE
        OpenXLA::xla
)
```

## 注意事项

- OpenXLA 主要生成静态库，如需共享库可能需要修改 BUILD 文件
- Bazel 构建产物位于 `bazel-bin` 目录
- 头文件通过 `bazel-xla` 软链接访问
