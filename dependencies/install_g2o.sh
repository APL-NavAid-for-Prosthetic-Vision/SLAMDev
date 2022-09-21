#!/bin/bash

#######################################
# Bash script for install G2O from source
# Written by Nicolas Norena-Acosta
#
# tested in Ubuntu 18.04 and 20.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../slamdev_temp

#
GIT_REPO_G2O='https://github.com/RainerKuemmerle/g2o.git'
REPO_NAME='g2o'
REPO_VERSION="20201223_git"
CMAKE_INSTALL_PREFIX="/usr/local"
CMAKE_ARG="-DBUILD_WITH_MARCH_NATIVE=OFF \
                -DG2O_BUILD_APPS=OFF  \
                -DG2O_BUILD_EXAMPLES=OFF \
                -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}"
J="-j7"

function depend() {
    # Required packages
    sudo apt -y install libeigen3-dev libsuitesparse-dev qt5-default
}

function copy_cmake() {
  # this solves an issues linking with libsuitesparse-dev headers
  echo sudo cp g2o_cmake/* ${CMAKE_INSTALL_PREFIX}/lib/cmake/g2o
  sudo cp g2o_cmake/* ${CMAKE_INSTALL_PREFIX}/lib/cmake/g2o	
}

function build() {
depend
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"g20\" already exists, updating .."
    pushd ${REPO_NAME}
    #git checkout 'master'
    git checkout "tags/${REPO_VERSION}"
else
    echo '#Downloading G20 ..'
    git clone ${GIT_REPO_G2O}
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}"
fi

mkdir -p 'build'
pushd 'build'
cmake ${CMAKE_ARG} ..
make ${J}
sudo make install ${J}
      
popd # 'build'
popd # ${REPO_NAME}
popd # ${TEMP} -> $ROOT_BASE

# solves issues link with SuiteSparse headers
copy_cmake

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
