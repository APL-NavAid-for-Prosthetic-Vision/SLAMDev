#!/bin/bash

#######################################
# Bash script for installing opencv from source
# Written by Nicolas Norena-Acosta
#
# tested in Ubuntu 20.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../slamdev_temp

#
GIT_REPO='https://github.com/opencv/opencv.git'
GIT_REPO_2='https://github.com/opencv/opencv_contrib.git'
REPO_VERSION="4.5.5"
REPO_NAME='opencv'
REPO_NAME_2="opencv_contrib"
SRC_BASE_DIR="${TEMP}/${REPO_NAME}"
INSTALL_PREFIX_NAME="${REPO_NAME}_v${REPO_VERSION}"
CMAKE_INSTALL_PREFIX="/usr/local/${INSTALL_PREFIX_NAME}"
CMAKE_ARG="-DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX} -DCMAKE_BUILD_TYPE=Release \
 -DWITH_TBB=ON \
 -DBUILD_EXAMPLES=OFF \
 -DPYTHON_DEFAULT_EXECUTABLE=/usr/bin/python3.8 \
 -DBUILD_opencv_python2=OFF \
 -DOPENCV_EXTRA_MODULES_PATH=${SRC_BASE_DIR}/opencv_contrib/modules"
# can turn this off if build fails
#-DBUILD_opencv_viz=OFF \

# Jetson AGX- volta 
#CUDA_ARCH=7.2
# Jetson Orin - Ampere
CUDA_ARCH=8.7
CMAKE_ARG_CUDA="-DCUDA_ARCH_BIN=${CUDA_ARCH} -DWITH_CUDA=ON -DENABLE_FAST_MATH=1 -DCUDA_FAST_MATH=1"
CUDA_ENABLED=true
J="-j7"

function dependencies() {
    # Required packages
    sudo apt-get -y install libavcodec-dev libavformat-dev libswscale-dev libgtk-3-dev
    sudo apt-get -y install libgstreamer-plugins-base1.0-dev libgstreamer1.0-dev
    sudo apt-get -y install libtbb2 libtbb-dev libdc1394-22-dev libjpeg-dev libpng-dev libwebp-dev libopenexr-dev libtiff-dev python3-dev python3-numpy
    sudo apt-get -y install libeigen3-dev
    sudo apt-get -y install libhdf5-serial-dev
}

function build() {
dependencies
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"opencv\" already exists, updating .."
    #base dir
    pushd ${REPO_NAME}
    #repo dir - contrib modules
    pushd ${REPO_NAME_2}
    git checkout "tags/${REPO_VERSION}" 
    popd
    #repo dir - same name
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}" 
else
    # create base dir - opencv
    mkdir -p ${REPO_NAME}
    pushd ${REPO_NAME}
    echo "#Downloading ${REPO_NAME_2} .."
    git clone ${GIT_REPO_2}
    pushd ${REPO_NAME_2}
    git checkout "tags/${REPO_VERSION}"
    popd 
    echo "#Downloading ${REPO_NAME} .."
    git clone ${GIT_REPO}
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}"
fi

mkdir -p 'build'
pushd 'build'
if [ "$CUDA_ENABLED" = true ]; then
    echo "# CUDA_ENABLED for cmake config .."
    cmake ${CMAKE_ARG} ${CMAKE_ARG_CUDA} ..
else
    echo "# cmake config .."
    cmake ${CMAKE_ARG} ..
fi

make ${J}
sudo make install ${J}
      
popd # 'build'
popd # ${REPO_NAME}
popd # ${REPO_NAME} base dir
popd # ${TEMP} -> $ROOT_BASE

}

function clean() {
    pushd ${TEMP}
    rm -rf ${REPO_NAME}
    popd
}



COMMAND=${1:-build}
shift

if [ "$(type -t ${COMMAND,,})" == "function" ]; then
    ${COMMAND,,} $@
else
    echo "Invalid command: ${COMMAND,,}"
fi
