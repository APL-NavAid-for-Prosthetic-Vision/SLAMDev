
SET(SRC_ROOT_FILES "${RTABMAP_SRC_PATH}/corelib")
SET(SRC_ROOT_SRC_FILES "${SRC_ROOT_FILES}/src")
SET(SRC_FILES
    ${SRC_ROOT_SRC_FILES}/Rtabmap.cpp
    ${SRC_ROOT_SRC_FILES}/RtabmapThread.cpp
    
    ${SRC_ROOT_SRC_FILES}/Statistics.cpp

    ${SRC_ROOT_SRC_FILES}/Memory.cpp
    
    ${SRC_ROOT_SRC_FILES}/DBDriver.cpp
    ${SRC_ROOT_SRC_FILES}/DBDriverSqlite3.cpp
    ${SRC_ROOT_SRC_FILES}/DBReader.cpp
    
    ${SRC_ROOT_SRC_FILES}/Recovery.cpp
    
    ${SRC_ROOT_SRC_FILES}/Camera.cpp
    ${SRC_ROOT_SRC_FILES}/CameraThread.cpp
    ${SRC_ROOT_SRC_FILES}/CameraModel.cpp
    
    ${SRC_ROOT_SRC_FILES}/camera/CameraFreenect.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraFreenect2.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraImages.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraK4W2.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraK4A.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraOpenni.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraOpenNI2.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraOpenNICV.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraRealSense.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraRealSense2.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraRGBDImages.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoDC1394.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoFlyCapture2.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoImages.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoVideo.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoZed.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraStereoTara.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraVideo.cpp
    ${SRC_ROOT_SRC_FILES}/camera/CameraMyntEye.cpp
    
    ${SRC_ROOT_SRC_FILES}/EpipolarGeometry.cpp
    ${SRC_ROOT_SRC_FILES}/VisualWord.cpp
    ${SRC_ROOT_SRC_FILES}/VWDictionary.cpp
    ${SRC_ROOT_SRC_FILES}/BayesFilter.cpp
    ${SRC_ROOT_SRC_FILES}/Parameters.cpp
    ${SRC_ROOT_SRC_FILES}/Signature.cpp
    ${SRC_ROOT_SRC_FILES}/Features2d.cpp
    ${SRC_ROOT_SRC_FILES}/Transform.cpp
    ${SRC_ROOT_SRC_FILES}/GeodeticCoords.cpp
    
    ${SRC_ROOT_SRC_FILES}/util2d.cpp
    
    ${SRC_ROOT_SRC_FILES}/util3d.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_filtering.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_mapping.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_transforms.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_registration.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_surface.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_features.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_correspondences.cpp
    ${SRC_ROOT_SRC_FILES}/util3d_motion_estimation.cpp
    
    ${SRC_ROOT_SRC_FILES}/SensorData.cpp
    ${SRC_ROOT_SRC_FILES}/Graph.cpp
    ${SRC_ROOT_SRC_FILES}/Compression.cpp
    ${SRC_ROOT_SRC_FILES}/Link.cpp
    ${SRC_ROOT_SRC_FILES}/LaserScan.cpp
    
    ${SRC_ROOT_SRC_FILES}/Optimizer.cpp
    ${SRC_ROOT_SRC_FILES}/optimizer/OptimizerTORO.cpp
    ${SRC_ROOT_SRC_FILES}/optimizer/OptimizerG2O.cpp
    ${SRC_ROOT_SRC_FILES}/optimizer/OptimizerGTSAM.cpp
    ${SRC_ROOT_SRC_FILES}/optimizer/OptimizerCVSBA.cpp
    ${SRC_ROOT_SRC_FILES}/optimizer/OptimizerCeres.cpp
    ${SRC_ROOT_SRC_FILES}/
    ${SRC_ROOT_SRC_FILES}/Registration.cpp
    ${SRC_ROOT_SRC_FILES}/RegistrationIcp.cpp
    ${SRC_ROOT_SRC_FILES}/RegistrationVis.cpp
    
    ${SRC_ROOT_SRC_FILES}/Odometry.cpp
    ${SRC_ROOT_SRC_FILES}/OdometryThread.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryF2M.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryMono.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryF2F.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryFovis.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryViso2.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryDVO.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryOkvis.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryORBSLAM2.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryLOAM.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryMSCKF.cpp
    ${SRC_ROOT_SRC_FILES}/odometry/OdometryVINS.cpp
    
    ${SRC_ROOT_SRC_FILES}/IMUThread.cpp
    ${SRC_ROOT_SRC_FILES}/IMUFilter.cpp
    ${SRC_ROOT_SRC_FILES}/imufilter/ComplementaryFilter.cpp
    
    ${SRC_ROOT_SRC_FILES}/Stereo.cpp
    ${SRC_ROOT_SRC_FILES}/StereoDense.cpp
    ${SRC_ROOT_SRC_FILES}/StereoCameraModel.cpp
    ${SRC_ROOT_SRC_FILES}/stereo/StereoBM.cpp
    ${SRC_ROOT_SRC_FILES}/stereo/StereoSGBM.cpp
    
    ${SRC_ROOT_SRC_FILES}/OccupancyGrid.cpp
    
    ${SRC_ROOT_SRC_FILES}/MarkerDetector.cpp
    
    ${SRC_ROOT_SRC_FILES}/GainCompensator.cpp

    ${SRC_ROOT_SRC_FILES}/rtflann/ext/lz4.c
    ${SRC_ROOT_SRC_FILES}/rtflann/ext/lz4hc.c
    ${SRC_ROOT_SRC_FILES}/FlannIndex.cpp
    
    #clams stuff
    ${SRC_ROOT_SRC_FILES}/clams/discrete_depth_distortion_model_helpers.cpp
    ${SRC_ROOT_SRC_FILES}/clams/discrete_depth_distortion_model.cpp
    ${SRC_ROOT_SRC_FILES}/clams/frame_projector.cpp
    ${SRC_ROOT_SRC_FILES}/clams/slam_calibrator.cpp
    
    ${SRC_ROOT_SRC_FILES}/opencv/ORBextractor.cc
)

IF(OpenCV_VERSION_MAJOR EQUAL 2)
SET(SRC_FILES
    ${SRC_FILES}
    ${SRC_ROOT_SRC_FILES}/opencv/Orb.cpp
)
ENDIF(OpenCV_VERSION_MAJOR EQUAL 2)

SET(SRC_FILES
    ${SRC_FILES}
    ${SRC_ROOT_SRC_FILES}/opencv/solvepnp.cpp
)

# to get includes in visual studio
IF(MSVC)
    FILE(GLOB HEADERS
       ../include/${PROJECT_PREFIX}/core/*.h
    )
    SET(SRC_FILES ${SRC_FILES} ${HEADERS})
ENDIF(MSVC)

SET(INCLUDE_DIRS
    ${RTABMAP_SRC_PATH}/utilite/include/
	${RTABMAP_SRC_PATH}/corelib/include/
	${CATKIN_DEVEL_PREFIX}/include/rtabmap_apl/
	${CATKIN_DEVEL_PREFIX}/include/
	${SRC_ROOT_SRC_FILES}
	${OpenCV_INCLUDE_DIRS}
	${PCL_INCLUDE_DIRS}
	${ZLIB_INCLUDE_DIRS}
	#${CMAKE_CURRENT_SOURCE_DIR}
	#${CMAKE_CURRENT_BINARY_DIR}
)

SET(LIBRARIES
	${OpenCV_LIBS} 
	${PCL_LIBRARIES} 
	${ZLIB_LIBRARIES} 
)

IF(Sqlite3_FOUND)
    SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${Sqlite3_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${Sqlite3_LIBRARIES}
	)
ELSE()
	SET(SRC_FILES
		${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/sqlite3/sqlite3.c
	)
	 SET(INCLUDE_DIRS
	    ${SRC_ROOT_SRC_FILES}/sqlite3
		${INCLUDE_DIRS}
	)
ENDIF()

IF(TORCH_FOUND)
	SET(LIBRARIES
		${LIBRARIES}
		${TORCH_LIBRARIES}
	)
	SET(SRC_FILES
		${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/superpoint_torch/SuperPoint.cc
	)
	 SET(INCLUDE_DIRS
	    ${TORCH_INCLUDE_DIRS}
	    ${SRC_ROOT_SRC_FILES}/superpoint_torch
		${INCLUDE_DIRS}
	)
ENDIF(TORCH_FOUND)

IF(Python3_FOUND)
	SET(LIBRARIES
		${LIBRARIES}
		Python3::Python
	)
	SET(SRC_FILES
		${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/superglue_pytorch/SuperGlue.cpp
	)
	 SET(INCLUDE_DIRS
	    ${TORCH_INCLUDE_DIRS}
	    ${SRC_ROOT_SRC_FILES}/superglue_pytorch
		${INCLUDE_DIRS}
	)
ENDIF(Python3_FOUND)

IF(Freenect_FOUND)
	IF(Freenect_DASH_INCLUDES)
	   ADD_DEFINITIONS("-DFREENECT_DASH_INCLUDES")
	ENDIF(Freenect_DASH_INCLUDES)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${Freenect_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${Freenect_LIBRARIES}
	)
ENDIF(Freenect_FOUND)

IF(OpenNI2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${OpenNI2_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${OpenNI2_LIBRARIES}
	)
ENDIF(OpenNI2_FOUND)

IF(freenect2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${freenect2_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${freenect2_LIBRARIES}
	)
ENDIF(freenect2_FOUND)

IF(KinectSDK2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${KinectSDK2_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${KinectSDK2_LIBRARIES}
	)
ENDIF(KinectSDK2_FOUND)

IF(k4a_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${k4a_INCLUDE_DIRS}
	)
	IF(WIN32)
	    SET(LIBRARIES
			${LIBRARIES}
			${k4a_LIBRARIES}
		)
	ELSE()
		SET(LIBRARIES
			${LIBRARIES}
			k4a::k4a 
			k4a::k4arecord
		)
	ENDIF()
ENDIF(k4a_FOUND)

IF(RealSense_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${RealSense_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${RealSense_LIBRARIES}
	)
ENDIF(RealSense_FOUND)

IF(realsense2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${realsense2_INCLUDE_DIRS}
	)
	IF(WIN32)
	    SET(LIBRARIES
			${LIBRARIES}
			${RealSense2_LIBRARIES}
		)
	ELSE()
		SET(LIBRARIES
			${LIBRARIES}
			realsense2::realsense2 # target
		)
	ENDIF()
ENDIF(realsense2_FOUND)

IF(DC1394_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${DC1394_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${DC1394_LIBRARIES}
	)
ENDIF(DC1394_FOUND)

IF(FlyCapture2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${FlyCapture2_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${FlyCapture2_LIBRARIES}
	)
ENDIF(FlyCapture2_FOUND)

IF(mynteye_FOUND)
	SET(LIBRARIES
		${LIBRARIES}
		mynteye # target
	)
ENDIF(mynteye_FOUND)

IF(WITH_TORO)
	SET(SRC_FILES
    	${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/optimizer/toro3d/posegraph3.cpp
		${SRC_ROOT_SRC_FILES}/optimizer/toro3d/treeoptimizer3_iteration.cpp
		${SRC_ROOT_SRC_FILES}/optimizer/toro3d/treeoptimizer3.cpp
	
		${SRC_ROOT_SRC_FILES}/optimizer/toro3d/posegraph2.cpp
		${SRC_ROOT_SRC_FILES}/optimizer/toro3d/treeoptimizer2.cpp
	)
ENDIF(WITH_TORO)

IF(G2O_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${G2O_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${G2O_LIBRARIES}
	)
	SET(SRC_FILES
    	${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/optimizer/g2o/edge_se3_xyzprior.cpp
	)
	IF(WITH_VERTIGO)
		SET(SRC_FILES
    		${SRC_FILES}
			${SRC_ROOT_SRC_FILES}/optimizer/vertigo/g2o/edge_se2Switchable.cpp
			${SRC_ROOT_SRC_FILES}/optimizer/vertigo/g2o/edge_se3Switchable.cpp
			${SRC_ROOT_SRC_FILES}/optimizer/vertigo/g2o/edge_switchPrior.cpp
			${SRC_ROOT_SRC_FILES}/optimizer/vertigo/g2o/types_g2o_robust.cpp
			${SRC_ROOT_SRC_FILES}/optimizer/vertigo/g2o/vertex_switchLinear.cpp
		)
	ENDIF(WITH_VERTIGO)
ENDIF(G2O_FOUND)

IF(cvsba_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${cvsba_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${cvsba_LIBS}
	)
ENDIF(cvsba_FOUND)

IF(CERES_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${CERES_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${CERES_LIBRARIES}
	)
ENDIF(CERES_FOUND)

IF(libpointmatcher_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${libpointmatcher_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${libpointmatcher_LIBRARIES}
	)
ENDIF(libpointmatcher_FOUND)

IF(FastCV_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${FastCV_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${FastCV_LIBRARIES}
	)
ENDIF(FastCV_FOUND)

IF(loam_velodyne_FOUND)
	SET(INCLUDE_DIRS 
		${INCLUDE_DIRS} 
		${loam_velodyne_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${loam_velodyne_LIBRARIES}
	)
ENDIF(loam_velodyne_FOUND)

IF(ZED_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${ZED_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${ZED_LIBRARIES}
	)
	IF(CUDA_FOUND)
		SET(INCLUDE_DIRS
			${INCLUDE_DIRS}
			${CUDA_INCLUDE_DIRS}
		)
		SET(LIBRARIES
			${LIBRARIES}
			${CUDA_LIBRARIES}
		)
	ENDIF(CUDA_FOUND)
ENDIF(ZED_FOUND)

IF(octomap_FOUND)
    SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${OCTOMAP_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${OCTOMAP_LIBRARIES}
	)
	SET(SRC_FILES
    	${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/OctoMap.cpp
	)
ENDIF(octomap_FOUND)

IF(AliceVision_FOUND)
  SET(LIBRARIES
    ${LIBRARIES}
    aliceVision_mesh 
    aliceVision_sfmDataIO)
ENDIF(AliceVision_FOUND)

IF(libfovis_FOUND)
    SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${libfovis_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${libfovis_LIBRARIES}
	)
ENDIF(libfovis_FOUND)

IF(libviso2_FOUND)
    SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${libviso2_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${libviso2_LIBRARIES}
	)
ENDIF(libviso2_FOUND)

IF(dvo_core_FOUND)
    SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${dvo_core_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${dvo_core_LIBRARIES}
	)
ENDIF(dvo_core_FOUND)

IF(okvis_FOUND)
    SET(INCLUDE_DIRS
		${OKVIS_INCLUDE_DIRS}
		${BRISK_INCLUDE_DIRS}
		${OPENGV_INCLUDE_DIRS}
		${CERES_INCLUDE_DIRS}
		${INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${OKVIS_LIBRARIES}
		${BRISK_LIBRARIES}
		${OPENGV_LIBRARIES}
		${CERES_LIBRARIES}
		${LIBRARIES}
	)
ENDIF(okvis_FOUND)

IF(msckf_vio_FOUND)
    SET(INCLUDE_DIRS
		${msckf_vio_INCLUDE_DIRS}
		${INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${msckf_vio_LIBRARIES}
		${LIBRARIES}
	)
ENDIF(msckf_vio_FOUND)

IF(vins_FOUND)
    SET(INCLUDE_DIRS
		${vins_INCLUDE_DIRS}
		${INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${vins_LIBRARIES}
		${LIBRARIES}
	)
ENDIF(vins_FOUND)

IF(ORB_SLAM2_FOUND)
    SET(INCLUDE_DIRS
        ${ORB_SLAM2_INCLUDE_DIRS} #before so that g2o includes are taken from ORB_SLAM2 directory before the official g2o one
		${INCLUDE_DIRS}
	)
	SET(LIBRARIES
	    ${ORB_SLAM2_LIBRARIES}
		${LIBRARIES}
	)
ENDIF(ORB_SLAM2_FOUND)

IF(GTSAM_FOUND)
	# Make sure GTSAM is built with system Eigen, not the included one in its package
	IF(GTSAM_INCLUDE_DIR)
		SET(INCLUDE_DIRS 
			${INCLUDE_DIRS} 
			${GTSAM_INCLUDE_DIR} 
		)
	ELSE()
		SET(INCLUDE_DIRS 
			${INCLUDE_DIRS} 
			${GTSAM_INCLUDE_DIRS}
		)
	ENDIF()
	SET(SRC_FILES
    	${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/optimizer/gtsam/GravityFactor.cpp
	)
	IF(WIN32)
		# GTSAM should be built in STATIC on Windows to avoid "error C2338: THIS_METHOD_IS_ONLY_FOR_1x1_EXPRESSIONS" when building GTSAM
		add_definitions("-DGTSAM_IMPORT_STATIC") 
	ENDIF(WIN32)
	SET(LIBRARIES
		${LIBRARIES}
		gtsam # Windows: Place static libs at the end
	)
ENDIF(GTSAM_FOUND)

IF(WITH_MADGWICK)
	SET(SRC_FILES
		${SRC_FILES}
		${SRC_ROOT_SRC_FILES}/imufilter/MadgwickFilter.cpp
	)
ENDIF(WITH_MADGWICK)

####################################
# Generate resources files
####################################
file(MAKE_DIRECTORY ${CATKIN_DEVEL_PREFIX}/resources)
CONFIGURE_FILE(${SRC_ROOT_SRC_FILES}/resources/DatabaseSchema.sql.in ${CATKIN_DEVEL_PREFIX}/resources/DatabaseSchema.sql)

SET(R
	${CATKIN_DEVEL_PREFIX}/resources/DatabaseSchema.sql
)

#replace semicolons by spaces
foreach(arg ${R})
   set(RESOURCES "${RESOURCES}" "${arg}")
endforeach(arg ${R})

SET(RESOURCES_HEADERS 
	${CATKIN_DEVEL_PREFIX}/include/DatabaseSchema_sql.h 
)


ADD_CUSTOM_COMMAND(
	OUTPUT ${RESOURCES_HEADERS}
	COMMAND ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/rtabmap_apl-res_tool -n rtabmap -p ${CATKIN_DEVEL_PREFIX}/include/ ${RESOURCES}
	COMMENT "[Creating resources]"
	DEPENDS ${R} res_tool
)


####################################
# Generate resources files END
####################################

add_definitions(${PCL_DEFINITIONS})


# Make sure the compiler can find include files from our library.
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

# Add binary that is built from the source file "main.cpp".
# The extension is automatically found.
#ADD_LIBRARY(rtabmap_core ${SRC_FILES} ${RESOURCES_HEADERS})
cs_add_library(rtabmap_apl_core  ${SRC_FILES} ${RESOURCES_HEADERS})
TARGET_LINK_LIBRARIES(rtabmap_apl_core rtabmap_apl_utilite ${LIBRARIES})

SET_TARGET_PROPERTIES(
	rtabmap_apl_core
   PROPERTIES
     VERSION ${RTABMAP_VERSION}
     SOVERSION ${RTABMAP_MAJOR_VERSION}.${RTABMAP_MINOR_VERSION}
)

#cs_install()

INSTALL(TARGETS rtabmap_apl_core
        RUNTIME DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime
        LIBRARY DESTINATION "${CATKIN_PACKAGE_LIB_DESTINATION}" COMPONENT devel
        ARCHIVE DESTINATION "${CATKIN_PACKAGE_LIB_DESTINATION}" COMPONENT devel)
		
install(DIRECTORY ${SRC_ROOT_FILES}/include/ 
		DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
		COMPONENT devel 
		FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp" 
		PATTERN ".svn" EXCLUDE)

install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/include/
		DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
		COMPONENT devel 
		FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp" 
		PATTERN ".svn" EXCLUDE)

#[[
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/lib/
        DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
        FILES_MATCHING PATTERN "libgrtabmap_apl_core*")
]]
