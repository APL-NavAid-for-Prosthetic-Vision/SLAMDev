SET(SRC_UTILITE_ROOT_FILES "${RTABMAP_SRC_PATH}/utilite")
SET(SRC_resource_generator_FILES "${SRC_UTILITE_ROOT_FILES}/resource_generator")
SET(SRC_FILES
    ${SRC_resource_generator_FILES}/main.cpp
)

SET(INCLUDE_DIRS
    ${SRC_UTILITE_ROOT_FILES}/include
)

# Make sure the compiler can find include files from our library.
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

# Add binary called "resource_tool" that is built from the source file "main.cpp".
# The extension is automatically found.
#ADD_EXECUTABLE(res_tool ${SRC_FILES})
cs_add_executable(res_tool ${SRC_FILES})
TARGET_LINK_LIBRARIES(res_tool rtabmap_apl_utilite)
 
SET_TARGET_PROPERTIES(
  res_tool 
  PROPERTIES
    VERSION ${UTILITE_VERSION} 
    SOVERSION ${UTILITE_VERSION}
  OUTPUT_NAME rtabmap_apl-res_tool
)

INSTALL(TARGETS res_tool
		RUNTIME DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime
        BUNDLE DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime)
#[[        
install(DIRECTORY ${CATKIN_DEVEL_PREFIX}/bin/
        DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
        FILES_MATCHING PATTERN "*res_tool*")
]]