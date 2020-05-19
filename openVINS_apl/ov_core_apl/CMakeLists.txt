cmake_minimum_required(VERSION 2.8.8)

# Project name
project(ov_core_apl)

# Find catkin (the ROS build system)
find_package(catkin QUIET COMPONENTS roscpp rosbag tf std_msgs geometry_msgs sensor_msgs nav_msgs visualization_msgs cv_bridge)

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
    SET(OPENVINS_CORE_ROOT ${PROJECT_SOURCE_DIR}/../openvins_apl/open_vins/ov_core)
    
    file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/include)
    file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin)

    file(COPY ${OPENVINS_CORE_ROOT}/src/
        DESTINATION ${CATKIN_DEVEL_PREFIX}/include/${PROJECT_NAME}/
        FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp"
    )

    catkin_package(
        CATKIN_DEPENDS roscpp rosbag tf std_msgs geometry_msgs sensor_msgs nav_msgs visualization_msgs cv_bridge
        INCLUDE_DIRS ${CATKIN_DEVEL_PREFIX}/include/${PROJECT_NAME}/
        LIBRARIES ov_core_apl_lib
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
        ${OPENVINS_CORE_ROOT}/src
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

##################################################
# Make the core library
##################################################
add_library(ov_core_apl_lib SHARED
        ${OPENVINS_CORE_ROOT}/src/dummy.cpp
        ${OPENVINS_CORE_ROOT}/src/init/InertialInitializer.cpp
        ${OPENVINS_CORE_ROOT}/src/sim/BsplineSE3.cpp
        ${OPENVINS_CORE_ROOT}/src/track/TrackBase.cpp
        ${OPENVINS_CORE_ROOT}/src/track/TrackAruco.cpp
        ${OPENVINS_CORE_ROOT}/src/track/TrackDescriptor.cpp
        ${OPENVINS_CORE_ROOT}/src/track/TrackKLT.cpp
        ${OPENVINS_CORE_ROOT}/src/track/TrackSIM.cpp
        ${OPENVINS_CORE_ROOT}/src/types/Landmark.cpp
        ${OPENVINS_CORE_ROOT}/src/feat/Feature.cpp
        ${OPENVINS_CORE_ROOT}/src/feat/FeatureInitializer.cpp
)
target_link_libraries(ov_core_apl_lib ${thirdparty_libraries})

if (catkin_FOUND)
    target_include_directories(ov_core_apl_lib PUBLIC ${CATKIN_DEVEL_PREFIX}/include/${PROJECT_NAME})
else ()
    target_include_directories(ov_core_apl_lib PUBLIC ${OPENVINS_CORE_ROOT}/src)
endif()

##################################################
# Make binary files!
##################################################
if (catkin_FOUND)
    add_executable(test_tracking ${OPENVINS_CORE_ROOT}/src/test_tracking.cpp)
    target_link_libraries(test_tracking ov_core_apl_lib ${thirdparty_libraries})
endif()


add_executable(test_webcam ${OPENVINS_CORE_ROOT}/src/test_webcam.cpp)
target_link_libraries(test_webcam ov_core_apl_lib ${thirdparty_libraries})


