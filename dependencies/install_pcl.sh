#!/bin/bash

#######################################
# Bash script for install octomap from source
# Written by Nicolas Norena-Acosta
#
# tested on Ubuntu 18.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../slamdev_temp

#
GIT_REPO='https://github.com/PointCloudLibrary/pcl.git'
REPO_VERSION="1_12_1"
REPO_BRANCH="master" # bug 1_12_0 resolved in 1_12_1 (master)
REPO_NAME='pcl'
CMAKE_INSTALL_PREFIX="/usr/local/pcl_${REPO_VERSION}"
CUDA_CONFIG="-DWITH_CUDA=ON"
CMAKE_ARG="-DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX} -DCMAKE_BUILD_TYPE=Release -DBUILD_examples=OFF \ 
            -DWITH_VTK=OFF -DWITH_QT=OFF -DWITH_OPENMP=ON ${CUDA_CONFIG}"
J="-j7"

function depend() {
    # Required packages
    #sudo apt -y install doxygen

    sudo apt-get -y install mpi-default-dev openmpi-bin openmpi-common clang-format-10
    sudo apt-get -y install libflann-dev
    sudo apt-get -y install libflann1.9
    sudo apt-get -y install libboost-dev
    sudo apt-get -y install libeigen3-dev
}

function build() {
#depend
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"${REPO_NAME}\" already exists, updating .."
    pushd ${REPO_NAME}
    git checkout "${REPO_BRANCH}" 
else
    echo '#Downloading octomap ..'
    git clone ${GIT_REPO}
    pushd ${REPO_NAME}
    git checkout "${REPO_BRANCH}"
fi

mkdir -p 'build'
pushd 'build'
cmake ${CMAKE_ARG} ..
make ${J}
sudo make install ${J}
      
popd # 'build'
popd # ${REPO_NAME}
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
