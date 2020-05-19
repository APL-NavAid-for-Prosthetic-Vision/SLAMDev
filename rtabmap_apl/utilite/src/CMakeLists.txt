
SET(RTAB_UTILITE_SRC_FILES "${RTABMAP_SRC_PATH}/utilite/src")
SET(SRC_FILES
    ${RTAB_UTILITE_SRC_FILES}/UEventsManager.cpp
    ${RTAB_UTILITE_SRC_FILES}/UEventsHandler.cpp
    ${RTAB_UTILITE_SRC_FILES}/UEventsSender.cpp
    ${RTAB_UTILITE_SRC_FILES}/UFile.cpp
    ${RTAB_UTILITE_SRC_FILES}/UDirectory.cpp
    ${RTAB_UTILITE_SRC_FILES}/UConversion.cpp
    ${RTAB_UTILITE_SRC_FILES}/ULogger.cpp
    ${RTAB_UTILITE_SRC_FILES}/UThread.cpp
    ${RTAB_UTILITE_SRC_FILES}/UTimer.cpp
    ${RTAB_UTILITE_SRC_FILES}/UProcessInfo.cpp
    ${RTAB_UTILITE_SRC_FILES}/UVariant.cpp
)


if(catkin_FOUND)
    SET(INCLUDE_DIRS
        ${CATKIN_DEVEL_PREFIX}/include
        ${PTHREADS_INCLUDE_DIR}
    )
else()
    SET(INCLUDE_DIRS
        ${RTAB_UTILITE_SRC_FILES}/../include
        ${PTHREADS_INCLUDE_DIR}
    )
endif()
# Make sure the compiler can find include files from our library.
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

ADD_LIBRARY(rtabmap_utilite ${SRC_FILES})
IF(MINGW)
    TARGET_LINK_LIBRARIES(rtabmap_utilite ${PTHREADS_LIBRARY} "-lpsapi")
ELSEIF(WIN32 OR MSVC)
	FIND_LIBRARY(PSAPI_LIBRARIES NAMES psapi libpsapi.dll.a libpsapi.a libpsapi.lib )
	TARGET_LINK_LIBRARIES(rtabmap_utilite ${PSAPI_LIBRARIES})
ELSE()
    TARGET_LINK_LIBRARIES(rtabmap_utilite ${PTHREADS_LIBRARY})
ENDIF()


SET_TARGET_PROPERTIES(
     rtabmap_utilite
   PROPERTIES
     VERSION ${RTABMAP_VERSION}
     SOVERSION ${RTABMAP_MAJOR_VERSION}.${RTABMAP_MINOR_VERSION}
)

if(NOT catkin_FOUND)
    INSTALL(TARGETS rtabmap_utilite
            RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT runtime
            LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT devel
            ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT devel)
            
    install(DIRECTORY ${RTAB_UTILITE_SRC_FILES}/../include/ DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT devel FILES_MATCHING PATTERN "*.h" PATTERN ".svn" EXCLUDE)
endif()