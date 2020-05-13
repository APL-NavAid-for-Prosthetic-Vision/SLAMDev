# - Find blas alias libblas-dev
# This module finds an installed blas package.
#
# It sets the following variables:
#  blas_FOUND       - Set to false, or undefined, if blas isn't found.
#  blas_INCLUDE_DIRS - The blas include directory.
#  blas_LIBRARIES     - The blas library to link against.

find_package(PkgConfig)
pkg_check_modules(PC_blas QUIET blas-netlib)

find_path(blas_INCLUDE_DIRS 
   NAMES cblas*.h cblas-netlib.h
   PATH ${PC_blas_INCLUDE_DIRS}
   PATH_SUFFIXES blas
)
find_library(blas_LIBRARIES 
   NAMES blas
   PATH ${PC_blas_LIBRARY_DIRS}
   PATH_SUFFIXES blas
)

IF (blas_INCLUDE_DIRS AND blas_LIBRARIES)
   set(blas_VERSION ${PC_blas_VERSION})

   include(FindPackageHandleStandardArgs)
   find_package_handle_standard_args(blas
      FOUND_VAR blas_FOUND
      REQUIRED_VARS
         blas_LIBRARIES
         blas_INCLUDE_DIRS
      VERSION_VAR blas_VERSION
   )
   

ENDIF (blas_INCLUDE_DIRS AND blas_LIBRARIES)

IF (blas_FOUND)
   # show which blas was found only if not quiet
   IF (NOT blas_FIND_QUIETLY)
      MESSAGE(STATUS "Found blas: ${blas_LIBRARIES}")
   ENDIF (NOT blas_FIND_QUIETLY)
ELSE (blas_FOUND)
   # fatal error if blas is required but not found
   IF (blas_FIND_REQUIRED)
      MESSAGE(FATAL_ERROR "Could not find blas (libblas-dev)")
   ENDIF (blas_FIND_REQUIRED)
ENDIF (blas_FOUND)

