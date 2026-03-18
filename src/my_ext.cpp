#include <pybind11/pybind11.h>
namespace py = pybind11;

void launch_add(float*, float*, float*, int);

PYBIND11_MODULE(my_ext, m) {
  m.def("add", &launch_add, "GPU vector add");
}