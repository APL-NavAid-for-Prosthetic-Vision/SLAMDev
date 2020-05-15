cmake_minimum_required(VERSION 3.10.0)
project(g2o)


LIST(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeModules)

find_package(atlas REQUIRED)
find_package(Eigen3 REQUIRED)
find_package(suitesparse REQUIRED)

find_package(catkin_simple REQUIRED)

catkin_simple()

include(ExternalProject)

MESSAGE(STATUS "Eigen3 Version=${Eigen3_VERSION} ; INCLUDE_DIRS=${EIGEN3_INCLUDE_DIRS}")
IF( NOT EIGEN3_INCLUDE_DIRS )
    MESSAGE( FATAL_ERROR "Please point the environment variable EIGEN3_INCLUDE_DIR to the include directory of your Eigen3 installation.")
ENDIF()
include_directories(${EIGEN3_INCLUDE_DIRS})

IF(suitesparse_FOUND)
  MESSAGE(STATUS "suitesparse  INCLUDE_DIRS=${suitesparse_INCLUDE_DIRS}")
ENDIF(suitesparse_FOUND)

file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)

ExternalProject_Add(g2o_lib
  PREFIX g2o_lib
  GIT_REPOSITORY https://github.com/RainerKuemmerle/g2o.git
  UPDATE_COMMAND ""
  LOG_CONFIGURE ON
  LOG_UPDATE ON
  INSTALL_DIR    ${CATKIN_DEVEL_PREFIX}
  CONFIGURE_COMMAND cmake
      -DBUILD_WITH_MARCH_NATIVE=OFF
      -DG2O_BUILD_APPS=OFF 
      -DG2O_BUILD_EXAMPLES=OFF 
      -DG2O_USE_OPENGL=OFF
      -DCMAKE_INSTALL_PREFIX=<INSTALL_DIR>
      ../g2o_lib
  BUILD_COMMAND  make -j7
  INSTALL_COMMAND make install -j7
)

install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/include
        DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
        FILES_MATCHING PATTERN "*.h")
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/lib
        DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
        FILES_MATCHING PATTERN "libg2o*")
        
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/share/g2o
        DESTINATION ${CATKIN_GLOBAL_SHARE_DESTINATION}
        FILES_MATCHING PATTERN "*.cmake")
              
cs_export(INCLUDE_DIRS ${CATKIN_DEVEL_PREFIX}/include
          LIBRARIES g2o)
