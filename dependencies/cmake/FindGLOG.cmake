#  Try to find system glog library 
#
# It sets the following variables:
#  GLOG_FOUND       - Set to false, or undefined, if atlas isn't found.
#  GLOG_INCLUDE_DIRS - The GLOG include directory.
#  GLOG_LIBRARIES     - The GLOG library to link against.

find_package(PkgConfig REQUIRED)
pkg_check_modules(PC_glog QUIET glog)

find_path(GLOG_INCLUDE_DIRS
    NAMES logging.h 
    PATH ${PC_glog_INCLUDE_DIRS}
    PATH_SUFFIXES glog
)
find_library(GLOG_LIBRARIES
    NAMES glog
    PATH ${PC_glog_LIBRARY_DIRS}
)

if(GLOG_INCLUDE_DIRS AND GLOG_LIBRARIES)
   set(GLOG_VERSION ${PC_glog_VERSION})

   include(FindPackageHandleStandardArgs)
   find_package_handle_standard_args(glog
      FOUND_VAR GLOG_FOUND
      REQUIRED_VARS
            GLOG_LIBRARIES
            GLOG_INCLUDE_DIRS
      VERSION_VAR GLOG_VERSION
   )
endif()

if(GLOG_FOUND)
    if(NOT GLOG_FIND_QUIETLY)
        message(STATUS "FOUND GLOG: ${GLOG_LIBRARIES}")
    endif()
else()
    if(GLOG_FIND_REQUIRED)
        message(FATAL_ERROR "GLOG lib could not be found on your sytem")
    endif()
endif() 