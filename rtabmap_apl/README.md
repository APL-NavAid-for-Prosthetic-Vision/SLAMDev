# RTABMap_APL
This is a wrapper to the RTABMap library with additional support from the original version. Furthermore, it was tested to build on ROS Melodic with python3. The ROS Melodic was built from source. 

Original RTABMap : https://github.com/introlab/rtabmap.git

This modified version of RTABMap has been developed by JHUAPL.<br>
Developers:
Nicolas Norena-Acosta {nicolas.norena@jhuapl.edu}

### Dependencies
It is required to install the catkin_tools
```bash
#python2 for regular ros installed
sudo apt install python-catkin-tools
#python3 
sudo apt install python3-catkin-tools
```
** if using python3-catkin-tools from the APT repository it might conflict with some packages, you can install via pip.<br>
In the case of building from source  there is not need to have python2 for any packages but ROS Melodic will try to use python2 by default.


Run the following commands (Required packages):
```bash
sudo apt install libproj-dev libsqlite3-dev libpcl-dev libqt5svg5-dev libsuitesparse-dev libatlas-base-dev
```
There is a dependencies folder where some useful packages and scripts can be used. <b> only use the bash scripts, the catkin packages might cause some issues.</b>
This packages are NOT required but recommended:

- go2: https://github.com/RainerKuemmerle/g2o
- octomap: https://github.com/OctoMap/octomap.git

Use the Scripts as follow (all source is place on the root of the catkin project in a folder called 'temp'):<br>

g2o: it installs the master branch into the /usr/local
```bash
./install_g2o.sh build
```
octomap: it installs the version 1.9.0 into /usr/local
```bash
./install_octomap.sh build
```

## Installation

This package was modified to be built within catkin environment such as the libraries and headers are written into the devel folder when it is built.

- create a ros workspace
```bash
$ mkdir -p workspace/src
$ cd workspace/src
#pull repository
```
- From your workspace init and configure the catkin project (make sure to have source the ROS environment 'source /opt/ros/melodic/setup.bash')

```bash
$ catkin init
#if building python3
$ catkin config --cmake-args -DCMAKE_BUILD_TYPE=Release -DPYTHON_EXECUTABLE=/usr/bin/python3
#otherwise
$ catkin config --cmake-args -DCMAKE_BUILD_TYPE=Release
catkin build rtabmap_apl
```

## Potential Issues when installing

You might see the following issues.

1. the RenderingPythonTkWidgets library might not link because it is in odd location:<br>
-> solution:<br>
 sudo ln -s /usr/lib/python2.7/dist-packages/vtk/libvtkRenderingPythonTkWidgets.aarch64-linux-gnu.so /usr/lib/aarch64-linux-gnu/libvtkRenderingPythonTkWidgets.so

2. The imported target "vtk" references the file "/usr/bin/vtk" but this file does not exist. <br>
-> solution: <br> 
sudo ln -s /usr/bin/vtk6 /usr/bin/vtk


## Documentation of usage 

### Tools 

https://github.com/introlab/rtabmap/wiki/Multi-Session-Mapping-with-RTAB-Map-Tango#processing-the-databases-without-gui

1) Reprocess
```console
  ~$ rtabmap-reprocess --Optimizer/GravitySigma 0.3 --Mem/UseOdomGravity true "chalet1.db;chalet2.db;chalet3.db;chalet4.db" merged.db
```

if you want to reduce the size of the merged.db (the reference states to remove mirrors from database):

```console
  ~$ rtabmap-reprocess --Optimizer/GravitySigma 0.3 --Mem/UseOdomGravity true  --Mem/ReduceGraph true "chalet1.db;chalet2.db;chalet3.db;chalet4.db" reduced_merged.db
```

