cmake_minimum_required(VERSION 3.0.2)
project(octomap_catkin)

LIST(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeModules)

find_package(catkin_simple REQUIRED)

catkin_simple()

include(ExternalProject)

file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)
file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin)

set(VERSION 1.9.0)
ExternalProject_Add(
    octomap_src
    GIT_REPOSITORY https://github.com/OctoMap/octomap.git
    UPDATE_COMMAND ""
    GIT_TAG "v${VERSION}"
    CONFIGURE_COMMAND cmake      
      -DCMAKE_INSTALL_PREFIX=${CATKIN_DEVEL_PREFIX}
    ../octomap_src
  BUILD_COMMAND make -j7
  INSTALL_COMMAND make install -j7
)

cs_install()

#maybe redondant
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/include/octomap
        DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
        FILES_MATCHING PATTERN "*.h")
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/lib/
        DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
        FILES_MATCHING PATTERN "liboctomap*")
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin/
        DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
        FILES_MATCHING PATTERN "*octomap*")

cs_export(INCLUDE_DIRS ${CATKIN_DEVEL_PREFIX}/include
          LIBRARIES octomap)
