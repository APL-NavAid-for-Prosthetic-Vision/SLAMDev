#!/bin/bash

#######################################
# Bash script for install Ceres from source
# Written by Nicolas Norena-Acosta
#
# tested in Ubuntu 18.04 and 20.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../slamdev_temp

#
GIT_REPO_CERES="https://github.com/ceres-solver/ceres-solver.git"
REPO_NAME="ceres-solver"
REPO_VERSION="2.1.0"
CMAKE_INSTALL_PREFIX="/usr/local"
CMAKE_ARG="-DBUILD_EXAMPLES=OFF \
           -DBUILD_TESTING=OFF \
           -DBUILD_SHARED_LIBS=ON \
	   -DCMAKE_BUILD_TYPE=Release \
	   -DCERES_THREADING_MODEL=OPENMP \
           -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}"
J="-j7"

function depend() {
    # Required packages
    sudo apt -y install libsuitesparse-dev libgoogle-glog-dev libeigen3-dev libomp-dev
}

function build() {
depend
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"ceres-solver\" already exists, updating .."
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}" 
else
    echo "#Downloading ceres-solver .."
    git clone ${GIT_REPO_CERES}
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}" 
fi

mkdir -p "ceres-bin"
pushd "ceres-bin"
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
