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
GIT_REPO='https://github.com/OctoMap/octomap.git'
REPO_VERSION="v1.9.6"
REPO_NAME='octomap'
CMAKE_INSTALL_PREFIX="/usr/local/octomap"
JETSON_CONFIG="-DOCTOVIS_QT5=OFF -DBUILD_OCTOVIS_SUBPROJECT=OFF"
CMAKE_ARG="-DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX} -DCMAKE_BUILD_TYPE=Release \ 
            ${JETSON_CONFIG} -DOCTOMAP_OMP=ON"
J="-j7"

function depend() {
    # Required packages
    sudo apt -y install doxygen libqt4-dev libqt4-opengl-dev libqglviewer-dev-qt4
}

function build() {
#depend
mkdir -p ${TEMP}
pushd ${TEMP}
##
if [ -d ${REPO_NAME} ]; then
    echo "#file \"octomap\" already exists, updating .."
    pushd ${REPO_NAME}
    git checkout "tags/${REPO_VERSION}" 
else
    echo '#Downloading octomap ..'
    git clone ${GIT_REPO}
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
