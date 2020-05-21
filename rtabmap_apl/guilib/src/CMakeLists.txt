SET(RTAB_GUILIB_FILES "${RTABMAP_SRC_PATH}/guilib")
SET(GUILIB_SRC_FILES "${RTAB_GUILIB_FILES}/src")
### Qt Gui stuff ###
SET(headers_ui 
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/MainWindow.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/PreferencesDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/DatabaseViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/AboutDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ConsoleWidget.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ImageView.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/PdfPlot.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/StatsToolBox.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ProgressDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/utilite/UPlot.h
	${RTAB_GUILIB_FILES}/include/rtabmap/utilite/UImageView.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/CloudViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/OdometryViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/LoopClosureViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/DataRecorder.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/CameraViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/CalibrationDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ExportDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/PostProcessingDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ExportCloudsDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ExportBundlerDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/MapVisibilityWidget.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/GraphViewer.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/CreateSimpleCalibrationDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/ParametersToolBox.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/DepthCalibrationDialog.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/EditConstraintDialog.h
	${GUILIB_SRC_FILES}/3rdParty/QMultiComboBox.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/TexturingState.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/RecoveryState.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/EditDepthArea.h
	${RTAB_GUILIB_FILES}/include/rtabmap/gui/EditMapArea.h
)

SET(uis
    ${GUILIB_SRC_FILES}/ui/mainWindow.ui
    ${GUILIB_SRC_FILES}/ui/preferencesDialog.ui
    ${GUILIB_SRC_FILES}/ui/aboutDialog.ui
    ${GUILIB_SRC_FILES}/ui/consoleWidget.ui
    ${GUILIB_SRC_FILES}/ui/DatabaseViewer.ui
    ${GUILIB_SRC_FILES}/ui/loopClosureViewer.ui
    ${GUILIB_SRC_FILES}/ui/exportDialog.ui
    ${GUILIB_SRC_FILES}/ui/postProcessingDialog.ui
    ${GUILIB_SRC_FILES}/ui/exportCloudsDialog.ui
    ${GUILIB_SRC_FILES}/ui/calibrationDialog.ui
    ${GUILIB_SRC_FILES}/ui/createSimpleCalibrationDialog.ui
    ${GUILIB_SRC_FILES}/ui/depthCalibrationDialog.ui
    ${GUILIB_SRC_FILES}/ui/exportBundlerDialog.ui
    ${GUILIB_SRC_FILES}/ui/editConstraintDialog.ui
)

SET(qrc 
	${GUILIB_SRC_FILES}/GuiLib.qrc
)

IF(QT4_FOUND)
    # generate rules for building source files from the resources
    QT4_ADD_RESOURCES(srcs_qrc ${qrc})

    #Generate .h files from the .ui files
    QT4_WRAP_UI(moc_uis ${uis})

    #This will generate moc_* for Qt
    QT4_WRAP_CPP(moc_srcs ${headers_ui})
    ### Qt Gui stuff  end###
ELSE()
    QT5_ADD_RESOURCES(srcs_qrc ${qrc})
    QT5_WRAP_UI(moc_uis ${uis})
    QT5_WRAP_CPP(moc_srcs ${headers_ui})
ENDIF()


SET(SRC_FILES 
	${GUILIB_SRC_FILES}/MainWindow.cpp
	${GUILIB_SRC_FILES}/PreferencesDialog.cpp
	${GUILIB_SRC_FILES}/KeypointItem.cpp
	${GUILIB_SRC_FILES}/ImageView.cpp
	${GUILIB_SRC_FILES}/PdfPlot.cpp
	${GUILIB_SRC_FILES}/StatsToolBox.cpp
	${GUILIB_SRC_FILES}/ProgressDialog.cpp
	${GUILIB_SRC_FILES}/AboutDialog.cpp
	${GUILIB_SRC_FILES}/ConsoleWidget.cpp
	${GUILIB_SRC_FILES}/DatabaseViewer.cpp
	${GUILIB_SRC_FILES}/utilite/UPlot.cpp
	${GUILIB_SRC_FILES}/CloudViewer.cpp
	${GUILIB_SRC_FILES}/CloudViewerCellPicker.cpp
	${GUILIB_SRC_FILES}/CloudViewerInteractorStyle.cpp
	${GUILIB_SRC_FILES}/OdometryViewer.cpp
	${GUILIB_SRC_FILES}/LoopClosureViewer.cpp
	${GUILIB_SRC_FILES}/DataRecorder.cpp
	${GUILIB_SRC_FILES}/CameraViewer.cpp
	${GUILIB_SRC_FILES}/CalibrationDialog.cpp
	${GUILIB_SRC_FILES}/ExportDialog.cpp
	${GUILIB_SRC_FILES}/ExportBundlerDialog.cpp
	${GUILIB_SRC_FILES}/PostProcessingDialog.cpp
	${GUILIB_SRC_FILES}/ExportCloudsDialog.cpp
	${GUILIB_SRC_FILES}/EditConstraintDialog.cpp
	${GUILIB_SRC_FILES}/MapVisibilityWidget.cpp
	${GUILIB_SRC_FILES}/GraphViewer.cpp
	${GUILIB_SRC_FILES}/EditDepthArea.cpp
	${GUILIB_SRC_FILES}/EditMapArea.cpp
	${GUILIB_SRC_FILES}/CreateSimpleCalibrationDialog.cpp
	${GUILIB_SRC_FILES}/ParametersToolBox.cpp
	${GUILIB_SRC_FILES}/DepthCalibrationDialog.cpp
	${GUILIB_SRC_FILES}/3rdParty/QMultiComboBox.cpp
	${GUILIB_SRC_FILES}/opencv/vtkImageMatSource.cpp

	${moc_srcs} 
	${moc_uis} 
	${srcs_qrc}
)

# to get includes in visual studio
IF(MSVC)
    FILE(GLOB HEADERS
		${RTAB_GUILIB_FILES}/include/rtabmap/gui/*.h
    )
    SET(SRC_FILES ${SRC_FILES} ${HEADERS})
ENDIF(MSVC)

SET(INCLUDE_DIRS
	${RTABMAP_SRC_PATH}/corelib/include
	${RTABMAP_SRC_PATH}/utilite/include
	${RTAB_GUILIB_FILES}/include
	${GUILIB_SRC_FILES}
	${OpenCV_INCLUDE_DIRS}
	${CMAKE_CURRENT_BINARY_DIR} # for qt ui generated in binary dir
	${PCL_INCLUDE_DIRS}
)

# Hack as CameraRealsense2.h needs realsense2 include dir
IF(realsense2_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${realsense2_INCLUDE_DIRS}
	)
ENDIF(realsense2_FOUND)

IF(QT4_FOUND)
    INCLUDE(${QT_USE_FILE})
ENDIF(QT4_FOUND)

SET(LIBRARIES
    ${QT_LIBRARIES} 
	${OpenCV_LIBS} 
	${PCL_LIBRARIES}
)

IF(octomap_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${OCTOMAP_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${OCTOMAP_LIBRARIES}
	)
ENDIF(octomap_FOUND)

IF(CPUTSDF_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${CPUTSDF_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${CPUTSDF_LIBRARIES}
	)
ENDIF(CPUTSDF_FOUND)

IF(open_chisel_FOUND)
	SET(INCLUDE_DIRS
		${INCLUDE_DIRS}
		${open_chisel_INCLUDE_DIRS}
	)
	SET(LIBRARIES
		${LIBRARIES}
		${open_chisel_LIBRARIES}
	)
ENDIF(open_chisel_FOUND)

IF(VTK_USE_QVTK)
	SET(INCLUDE_DIRS ${INCLUDE_DIRS} ${QVTK_INCLUDE_DIR})
	SET(LIBRARIES ${LIBRARIES} ${QVTK_LIBRARY})
ENDIF(VTK_USE_QVTK)

#include files
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

add_definitions(${PCL_DEFINITIONS})

# create a library from the source files
ADD_LIBRARY(rtabmap_gui ${SRC_FILES})
# Linking with Qt libraries

TARGET_LINK_LIBRARIES(rtabmap_gui rtabmap_core rtabmap_utilite ${LIBRARIES})
IF(Qt5_FOUND)
    IF(Qt5Svg_FOUND)
        QT5_USE_MODULES(rtabmap_gui Widgets Core Gui Svg PrintSupport)
    ELSE()
        QT5_USE_MODULES(rtabmap_gui Widgets Core Gui PrintSupport)
    ENDIF()
ENDIF(Qt5_FOUND)

SET_TARGET_PROPERTIES(
     rtabmap_gui
   PROPERTIES
     VERSION ${RTABMAP_VERSION}
     SOVERSION ${RTABMAP_MAJOR_VERSION}.${RTABMAP_MINOR_VERSION}
)

INSTALL(TARGETS rtabmap_gui
        RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT runtime
        LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT devel
        ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT devel)
        
install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../include/ DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT devel FILES_MATCHING PATTERN "*.h" PATTERN ".svn" EXCLUDE)
