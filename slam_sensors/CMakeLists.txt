cmake_minimum_required(VERSION 2.8.3)
project(slam_sensors)

find_package(catkin REQUIRED COMPONENTS)

catkin_package()

# Install files
install(DIRECTORY launch meshes rviz urdf
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION})
