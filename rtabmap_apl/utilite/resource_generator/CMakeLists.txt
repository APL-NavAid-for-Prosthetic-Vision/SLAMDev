SET(RTAB_UTILITE_SRC_FILES "${RTABMAP_SRC_PATH}/utilite")
SET(RTAB_RESOURCE_GENERATOR_FILES "${RTAB_UTILITE_SRC_FILES}/resource_generator")
SET(SRC_FILES
    ${RTAB_RESOURCE_GENERATOR_FILES}/main.cpp
)

SET(INCLUDE_DIRS
    ${RTAB_UTILITE_SRC_FILES}/include
)

# Make sure the compiler can find include files from our library.
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

# Add binary called "resource_tool" that is built from the source file "main.cpp".
# The extension is automatically found.
ADD_EXECUTABLE(res_tool ${SRC_FILES})
TARGET_LINK_LIBRARIES(res_tool rtabmap_apl_utilite)
 
SET_TARGET_PROPERTIES(
  res_tool 
  PROPERTIES
    VERSION ${UTILITE_VERSION} 
    SOVERSION ${UTILITE_VERSION}
  OUTPUT_NAME rtabmap_apl-res_tool
)

#[[
INSTALL(TARGETS res_tool
		    RUNTIME DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime
        BUNDLE DESTINATION "${CATKIN_PACKAGE_BIN_DESTINATION}" COMPONENT runtime)
]]