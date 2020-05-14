# - Find atlas alias libatlas-base-dev
# This module finds an installed atlas package.
#
# It sets the following variables:
#  atlas_FOUND       - Set to false, or undefined, if atlas isn't found.
#  atlas_INCLUDE_DIRS - The atlas include directory.
#  atlas_LIBRARIES     - The atlas library to link against.

find_package(PkgConfig)
pkg_check_modules(PC_atlas QUIET blas-atlas lapack-atlas)

find_path(atlas_INCLUDE_DIRS 
   NAMES atlas_buildinfo.h atlas_*.h cblas-atlas.h clapack.h
   PATH ${PC_atlas_INCLUDE_DIRS}
   PATH_SUFFIXES atlas
)
find_library(atlas_LIBRARIES 
   NAMES lapack blas
   PATH ${PC_atlas_LIBRARY_DIRS}
   PATH_SUFFIXES atlas
)

IF (atlas_INCLUDE_DIRS AND atlas_LIBRARIES)
   set(atlas_VERSION ${PC_atlas_VERSION})

   include(FindPackageHandleStandardArgs)
   find_package_handle_standard_args(atlas
      FOUND_VAR atlas_FOUND
      REQUIRED_VARS
         atlas_LIBRARIES
         atlas_INCLUDE_DIRS
      VERSION_VAR atlas_VERSION
   )
   

ENDIF (atlas_INCLUDE_DIRS AND atlas_LIBRARIES)

IF (atlas_FOUND)
   # show which atlas was found only if not quiet
   IF (NOT atlas_FIND_QUIETLY)
      MESSAGE(STATUS "Found atlas: ${atlas_LIBRARIES}")
   ENDIF (NOT atlas_FIND_QUIETLY)
ELSE (atlas_FOUND)
   # fatal error if atlas is required but not found
   IF (atlas_FIND_REQUIRED)
      MESSAGE(FATAL_ERROR "Could not find atlas (libatlas-base-dev)")
   ENDIF (atlas_FIND_REQUIRED)
ENDIF (atlas_FOUND)

