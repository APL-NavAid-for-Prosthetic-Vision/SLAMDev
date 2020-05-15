cmake_minimum_required(VERSION 3.0.2)

# Project name
project(ov_msckf_apl)

# Include our cmake files
#LIST(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeModules)

# Find catkin (the ROS build system)
find_package(catkin REQUIRED COMPONENTS roscpp rosbag tf std_msgs geometry_msgs sensor_msgs nav_msgs visualization_msgs cv_bridge ov_core_apl)

# Include libraries
find_package(Eigen3 REQUIRED)
find_package(OpenCV 3 REQUIRED)
find_package(Boost REQUIRED COMPONENTS system filesystem thread date_time)

# display message to user
message(STATUS "EIGEN VERSION: " ${EIGEN3_VERSION})
message(STATUS "OPENCV VERSION: " ${OpenCV_VERSION})
message(STATUS "BOOST VERSION: " ${Boost_VERSION})

# Describe catkin project
if (catkin_FOUND)
    add_definitions(-DROS_AVAILABLE=1)
    SET(OPENVINS_MSCKF_ROOT ${PROJECT_SOURCE_DIR}/../openvins_apl/open_vins/ov_msckf)

    file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)
    file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin)

    catkin_package(
            CATKIN_DEPENDS roscpp rosbag tf std_msgs geometry_msgs sensor_msgs nav_msgs visualization_msgs cv_bridge ov_core_apl
            INCLUDE_DIRS ${OPENVINS_MSCKF_ROOT}/src
            LIBRARIES ov_msckf_apl_lib
    )
else()
    message(WARNING "CATKIN NOT FOUND BUILDING WITHOUT ROS!")
endif()

# Try to compile with c++11
# http://stackoverflow.com/a/25836953
include(CheckCXXCompilerFlag)
CHECK_CXX_COMPILER_FLAG("-std=c++11" COMPILER_SUPPORTS_CXX11)
CHECK_CXX_COMPILER_FLAG("-std=c++0x" COMPILER_SUPPORTS_CXX0X)
if(COMPILER_SUPPORTS_CXX11)
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
elseif(COMPILER_SUPPORTS_CXX0X)
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++0x")
else()
    message(STATUS "The compiler ${CMAKE_CXX_COMPILER} has no C++11 support. Please use a different C++ compiler.")
endif()

# Enable compile optimizations
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -O3 -fsee -fomit-frame-pointer -fno-signed-zeros -fno-math-errno -funroll-loops")

# Enable debug flags (use if you want to debug in gdb)
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -g3 -Wall -Wuninitialized -Wmaybe-uninitialized")

# Include our header files
include_directories(
        ${OPENVINS_MSCKF_ROOT}/src
        ${EIGEN3_INCLUDE_DIR}
        ${Boost_INCLUDE_DIRS}
        ${catkin_INCLUDE_DIRS}
)

# Set link libraries used by all binaries
list(APPEND thirdparty_libraries
        ${Boost_LIBRARIES}
        ${OpenCV_LIBRARIES}
        ${catkin_LIBRARIES}
)

# If we are not building with ROS then we need to manually link to its headers
# This isn't that elegant of a way, but this at least allows for building without ROS
# See this stackoverflow answer: https://stackoverflow.com/a/11217008/7718197
if (NOT catkin_FOUND)
    message(WARNING "MANUALLY LINKING TO OV_CORE LIBRARY....")
    include_directories(${OPENVINS_SRC_ROOT}/../open_vins/ov_core/src/)
    list(APPEND thirdparty_libraries ov_core_apl_lib)
endif()


##################################################
# Make the core library
##################################################
list(APPEND library_source_files
        ${OPENVINS_MSCKF_ROOT}/src/sim/Simulator.cpp
        ${OPENVINS_MSCKF_ROOT}/src/state/State.cpp
        ${OPENVINS_MSCKF_ROOT}/src/state/StateHelper.cpp
        ${OPENVINS_MSCKF_ROOT}/src/state/Propagator.cpp
        ${OPENVINS_MSCKF_ROOT}/src/core/VioManager.cpp
        ${OPENVINS_MSCKF_ROOT}/src/update/UpdaterHelper.cpp
        ${OPENVINS_MSCKF_ROOT}/src/update/UpdaterMSCKF.cpp
        ${OPENVINS_MSCKF_ROOT}/src/update/UpdaterSLAM.cpp
)
if (catkin_FOUND)
    list(APPEND library_source_files
        ${OPENVINS_MSCKF_ROOT}/src/core/RosVisualizer.cpp
    )
endif()
add_library(ov_msckf_apl_lib SHARED ${library_source_files})
target_link_libraries(ov_msckf_apl_lib ${thirdparty_libraries})
target_include_directories(ov_msckf_apl_lib PUBLIC ${OPENVINS_MSCKF_ROOT}/src)


##################################################
# Make binary files!
##################################################


if (catkin_FOUND)

    add_executable(run_serial_msckf ${OPENVINS_MSCKF_ROOT}/src/ros_serial_msckf.cpp)
    target_link_libraries(run_serial_msckf ov_msckf_apl_lib ${thirdparty_libraries})

    add_executable(run_subscribe_msckf ${OPENVINS_MSCKF_ROOT}/src/ros_subscribe_msckf.cpp)
    target_link_libraries(run_subscribe_msckf ov_msckf_apl_lib ${thirdparty_libraries})

    add_executable(run_simulation ${OPENVINS_MSCKF_ROOT}/src/run_simulation.cpp)
    target_link_libraries(run_simulation ov_msckf_apl_lib ${thirdparty_libraries})

else()

    add_executable(run_simulation ${OPENVINS_MSCKF_ROOT}/src/run_simulation.cpp)
    target_link_libraries(run_simulation ov_msckf_apl_lib ${thirdparty_libraries})

endif()


add_executable(test_sim_meas ${OPENVINS_MSCKF_ROOT}/src/test_sim_meas.cpp)
target_link_libraries(test_sim_meas ov_msckf_apl_lib ${thirdparty_libraries})

add_executable(test_sim_repeat ${OPENVINS_MSCKF_ROOT}/src/test_sim_repeat.cpp)
target_link_libraries(test_sim_repeat ov_msckf_apl_lib ${thirdparty_libraries})


##################################################
#  install libraries catkin
##################################################

if (catkin_FOUND)

    #[[ might not be needed , TODO:check and remove
    install(TARGETS ov_msckf_apl_lib
            RUNTIME DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime
            LIBRARY DESTINATION "${CATKIN_PACKAGE_LIB_DESTINATION}" COMPONENT devel
            ARCHIVE DESTINATION "${CATKIN_PACKAGE_LIB_DESTINATION}" COMPONENT devel)

    install(DIRECTORY ${OPENVINS_MSCKF_ROOT}
            DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
            COMPONENT devel 
            FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp")
    ]] 
endif()