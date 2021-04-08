#!/bin/bash

#######################################
# Bash script for install GTSAM from source
# Written by Nicolas Norena-Acosta
#
# tested on Ubuntu 18.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../slamdev_temp

#
GIT_REPO="https://github.com/borglab/gtsam.git"
REPO_VERSION="4.0.2"
REPO_NAME="gtsam"
CMAKE_INSTALL_PREFIX="/usr/local"
CMAKE_ARG="-DGTSAM_USE_SYSTEM_EIGEN=ON \
           -DGTSAM_BUILD_UNSTABLE=OFF \
           -DGTSAM_BUILD_WITH_MARCH_NATIVE=OFF \
           -DGTSAM_BUILD_EXAMPLES_ALWAYS=OFF \
           -DGTSAM_BUILD_TESTS=OFF \
           -DCMAKE_BUILD_TYPE=Release \
           -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}"
J="-j7"

function depend() {
    # Required packages
    sudo apt -y install libboost-all-dev libtbb-dev
}

function build() { 
depend	
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"gtsam\" already exists, updating .."
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}"
else
    echo '#Downloading ${REPO_NAME} ..'
    git clone ${GIT_REPO}
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}"
fi

mkdir -p 'build'
pushd 'build'
cmake ${CMAKE_ARG} ..
make "check" ${J}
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
