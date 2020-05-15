cmake_minimum_required(VERSION 3.0.2)
project(ceres)

LIST(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeModules)

find_package(catkin_simple REQUIRED)

catkin_simple()

IF( NOT EIGEN3_INCLUDE_DIRS )
    MESSAGE( FATAL_ERROR "Please point the environment variable EIGEN3_INCLUDE_DIR to the include directory of your Eigen3 installation.")
ENDIF()
include_directories(${EIGEN3_INCLUDE_DIRS})
MESSAGE(STATUS "Eigen Version=${Eigen3_VERSION} ; INCLUDE_DIRS=${EIGEN3_INCLUDE_DIRS}")

include(ExternalProject)

IF(glog_FOUND)
  MESSAGE(STATUS "glog_FOUND = ${glog_VERSION}; INCLUDE_DIRS=${glog_INCLUDE_DIRS}")
  #MESSAGE(STATUS "glog_catkin LIBRARIES=${glog_catkin_LIBRARIES}")
ELSE(glog_FOUND)
  MESSAGE(FATAL_ERROR "glog was not found!! ")
ENDIF(glog_FOUND)

IF(gflags_FOUND)
  MESSAGE(STATUS "gflags_FOUND = ${gflags_VERSION}; INCLUDE_DIRS=${gflags_INCLUDE_DIRS}")
  #MESSAGE(STATUS "gflags_catkin LIBRARIES=${gflags_LIBRARIES}")
ELSE(gflags_FOUND)
  MESSAGE(FATAL_ERROR "gflags was not found!! ")
ENDIF(gflags_FOUND)


IF(suitesparse_FOUND)
  MESSAGE(STATUS "suitesparse  INCLUDE_DIRS=${suitesparse_INCLUDE_DIRS}")
ENDIF(suitesparse_FOUND)

set(VERSION 1.14.0)

# The configure step fails at catkin_package() if this directory
# doesn't exist yet. Create it at configure time!
file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)
file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin)

# Patch away the linking to the gomp OpenMP implementation, in case we use the Intel OpenMP implementation and Clang.
if (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
  set(GOMP_PATCH "")
else (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
  set(GOMP_PATCH "--dry-run")
endif (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")

ExternalProject_Add(ceres_src
  PREFIX ceres_src
  GIT_REPOSITORY https://github.com/ceres-solver/ceres-solver.git
  GIT_TAG ${VERSION}
  UPDATE_COMMAND ""
  CONFIGURE_COMMAND cmake
    -DGFLAGS=ON
    -DGFLAGS_LIBRARY_DIR_HINTS=${gflags_LIBRARIES}
    -DGFLAGS_INCLUDE_DIR_HINTS=${gflags_INCLUDE_DIRS}
    -DGLOG_INCLUDE_DIR_HINTS=${glog_INCLUDE_DIRS}
    -DGLOG_LIBRARY_DIR_HINTS=${glog_LIBRARIES}
    -DBUILD_DOCUMENTATION=OFF
    -DSUITESPARSE_INCLUDE_DIR_HINTS=${suitesparse_INCLUDE_DIRS}
    -DSUITESPARSE_LIBRARY_DIR_HINTS=${suitesparse_LIBRARIES}
    -DBUILD_EXAMPLES=OFF
    -DBUILD_TESTING=OFF
    -DCMAKE_INSTALL_PREFIX=${CATKIN_DEVEL_PREFIX} -DBUILD_SHARED_LIBS=ON
    -DCMAKE_VERBOSE_MAKEFILE=ON
    -DCMAKE_BUILD_TYPE:STRING=Release
    -DCMAKE_CXX_FLAGS=-fPIC
    -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON
    -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON
    ../ceres_src
  BUILD_COMMAND make -j8
  INSTALL_COMMAND make install -j8
)

install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/include/ceres
        DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
        FILES_MATCHING PATTERN "*.h")
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/lib
        DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
        FILES_MATCHING PATTERN "libceres*")
cs_export(INCLUDE_DIRS ${CATKIN_DEVEL_PREFIX}/include
          LIBRARIES ceres)
