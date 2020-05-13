cmake_minimum_required(VERSION 3.0.2)
project(g2o)

LIST(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeModules)

find_package(catkin_simple REQUIRED)

catkin_simple(ALL_DEPS_REQUIRED)

MESSAGE(STATUS "Eigen3 Version=${EIGEN3_VERSION} ; INCLUDE_DIRS=${EIGEN3_INCLUDE_DIRS}")
IF( NOT EIGEN3_INCLUDE_DIRS )
    MESSAGE( FATAL_ERROR "Please point the environment variable EIGEN3_INCLUDE_DIR to the include directory of your Eigen3 installation.")
ENDIF()
include_directories(${EIGEN3_INCLUDE_DIRS})

IF(suitesparse_FOUND)
  MESSAGE(STATUS "suitesparse  INCLUDE_DIRS=${suitesparse_INCLUDE_DIRS}")
ENDIF(suitesparse_FOUND)

include(ExternalProject)

file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)
file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin)

set(BRANCH "master")
ExternalProject_Add(g2o_src
  GIT_REPOSITORY https://github.com/RainerKuemmerle/g2o.git
  UPDATE_COMMAND ""
  CONFIGURE_COMMAND cmake
      -DBUILD_WITH_MARCH_NATIVE=OFF
      -DG2O_BUILD_APPS=OFF -DG2O_BUILD_EXAMPLES=OFF 
      -DG2O_USE_OPENGL=OFF
      -DCMAKE_INSTALL_PREFIX=${CATKIN_DEVEL_PREFIX}
    ../g2o_src
  BUILD_COMMAND make -j6
  INSTALL_COMMAND make install -j6
)

install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/include/g2o
        DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
        FILES_MATCHING PATTERN "*.h")
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/lib/
        DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
        FILES_MATCHING PATTERN "libg2o*")

cs_export(INCLUDE_DIRS ${CATKIN_DEVEL_PREFIX}/include
          LIBRARIES g2o)
