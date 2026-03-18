include_guard(GLOBAL)

find_package(CUDAToolkit REQUIRED)

function(add_cuda_shared_library target)
  cmake_parse_arguments(ARG "" "" "SOURCES" ${ARGN})

  add_library(${target} SHARED ${ARG_SOURCES})
  set_target_properties(${target} PROPERTIES
    CUDA_SEPARABLE_COMPILATION ON
    POSITION_INDEPENDENT_CODE ON
  )

  if(USE_STATIC_CUDA_RUNTIME)
    target_link_libraries(${target} PRIVATE CUDA::cudart_static)
  else()
    target_link_libraries(${target} PRIVATE CUDA::cudart)
  endif()

  if(MSVC)
    target_compile_options(${target} PRIVATE
      $<$<CONFIG:Debug>:/MDd>
      $<$<CONFIG:Release>:/MD>
    )
  endif()
endfunction()