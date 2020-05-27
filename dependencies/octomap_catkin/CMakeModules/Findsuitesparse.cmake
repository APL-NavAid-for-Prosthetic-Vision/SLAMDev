# - Find suitesparse alias libsuitesparse-dev
# This module finds an installed suitesparse package.
#
# It sets the following variables:
#  suitesparse_FOUND       - Set to false, or undefined, if suitesparse isn't found.
#  suitesparse_INCLUDE_DIRS - The suitesparse include directory.
#  suitesparse_LIBRARIES     - The suitesparse library to link against.


find_path(suitesparse_INCLUDE_DIRS 
   NAMES umfpack.h SuiteSparse_config.h
   PATH "/usr/include"
   PATH_SUFFIXES suitesparse
)
find_library(suitesparse_LIBRARIES 
   NAMES suitesparseconfig umfpack 
   PATH "/usr/lib/aarch64-linux-gnu"
)

IF (suitesparse_INCLUDE_DIRS AND suitesparse_LIBRARIES)
   #set(suitesparse_VERSION )

   include(FindPackageHandleStandardArgs)
   find_package_handle_standard_args(suitesparse
      FOUND_VAR suitesparse_FOUND
      REQUIRED_VARS
         suitesparse_LIBRARIES
         suitesparse_INCLUDE_DIRS
      VERSION_VAR suitesparse_VERSION
   )
   

ENDIF (suitesparse_INCLUDE_DIRS AND suitesparse_LIBRARIES)

IF (suitesparse_FOUND)
   # show which suitesparse was found only if not quiet
   IF (NOT suitesparse_FIND_QUIETLY)
      MESSAGE(STATUS "Found suitesparse: ${suitesparse_LIBRARIES}")
   ENDIF (NOT suitesparse_FIND_QUIETLY)
ELSE (suitesparse_FOUND)
   # fatal error if suitesparse is required but not found
   IF (suitesparse_FIND_REQUIRED)
      MESSAGE(FATAL_ERROR "Could not find suitesparse (libsuitesparse-dev)")
   ENDIF (suitesparse_FIND_REQUIRED)
ENDIF (suitesparse_FOUND)

