SET(RTAB_UTILITE_SRC_FILES "${RTABMAP_SRC_PATH}/utilite")
SET(RTAB_RESOURCE_GENERATOR_FILES "${RTAB_UTILITE_SRC_FILES}/resource_generator")
SET(SRC_FILES
    ${RTAB_RESOURCE_GENERATOR_FILES}/main.cpp
)

if(catkin_FOUND)
  SET(INCLUDE_DIRS
    ${CATKIN_DEVEL_PREFIX}/include
  )
else()
  SET(INCLUDE_DIRS
    ${RTAB_UTILITE_SRC_FILES}/include
  )
endif()
# Make sure the compiler can find include files from our library.
INCLUDE_DIRECTORIES(${INCLUDE_DIRS})

# Add binary called "resource_tool" that is built from the source file "main.cpp".
# The extension is automatically found.
ADD_EXECUTABLE(res_tool ${SRC_FILES})
TARGET_LINK_LIBRARIES(res_tool rtabmap_utilite)
 
SET_TARGET_PROPERTIES(
  res_tool 
  PROPERTIES
    VERSION ${UTILITE_VERSION} 
    SOVERSION ${UTILITE_VERSION}
  OUTPUT_NAME rtabmap-res_tool
)

if(NOT catkin_FOUND)
  INSTALL(TARGETS res_tool
      RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT runtime
      BUNDLE DESTINATION "${CMAKE_BUNDLE_LOCATION}" COMPONENT runtime)
endif()