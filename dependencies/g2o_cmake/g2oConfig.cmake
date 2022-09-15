include(CMakeFindDependencyMacro)

find_dependency(Eigen3)
find_dependency(OpenGL)
find_dependency(SuiteSparse)

include("${CMAKE_CURRENT_LIST_DIR}/g2oTargets.cmake")

