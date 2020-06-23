#!/bin/bash

#######################################
# Bash script for building Sophus from source
# Written by Nicolas Norena-Acosta
#
# tested on Ubuntu 18.04
#######################################


ROOT_BASE=$(cd $(dirname "${BASH_SOURCE[0]}"); pwd -P)
TEMP=${ROOT_BASE}/../../../temp

#
GIT_REPO_URL="https://github.com/strasdat/Sophus.git"
REPO_NAME="Sophus"
#REPO_VERSION="v1.0.0"
REPO_VERSION="a621ff"
CMAKE_INSTALL_PREFIX="/usr/local"
CMAKE_ARG="-DCMAKE_BUILD_TYPE:STRING=Release \
           -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}"
J="-j7"

function depend() {
    # Required packages
    sudo apt -y install libeigen3-dev  
}

function build() {
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"Sophus\" already exists, updating .."
    pushd ${REPO_NAME}
    #git checkout "tags/${REPO_VERSION}" 
    git checkout "${REPO_VERSION}" 
else
    echo "#Downloading Sophus repo .."
    git clone ${GIT_REPO_URL}
    pushd ${REPO_NAME}
    #git checkout "tags/${REPO_VERSION}" 
    git checkout "${REPO_VERSION}" 
fi

mkdir -p "build"
pushd "build"
cmake ${CMAKE_ARG} ..
make ${J}
sudo make install ${J}
      
popd # 'build'
popd # ${REPO_NAME}
popd # ${TEMP} -> $ROOT_BASE

}

function clean() {
    pushd ${TEMP}
    sudo rm -rf ${REPO_NAME}
    popd
}

COMMAND=${1:-build}
shift

if [ "$(type -t ${COMMAND,,})" == "function" ]; then
    ${COMMAND,,} $@
else
    echo "Invalid command: ${COMMAND,,}"
fi
