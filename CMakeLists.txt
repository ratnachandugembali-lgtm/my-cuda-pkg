cmake_minimum_required(VERSION 3.24)
project(my_cuda_pkg LANGUAGES CXX CUDA)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")
include(FindCUDAToolkitWrappers)

find_package(Python COMPONENTS Interpreter Development.Module REQUIRED)
find_package(pybind11 CONFIG REQUIRED)

add_cuda_shared_library(my_ext SOURCES src/my_ext.cu src/my_ext.cpp)
target_link_libraries(my_ext PRIVATE pybind11::module)
target_include_directories(my_ext PRIVATE ${Python_INCLUDE_DIRS})

install(TARGETS my_ext LIBRARY DESTINATION my_ext)