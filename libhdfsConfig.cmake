# libhdfsConfig.cmake
# CMake configuration file for libhdfs

# Compute installation prefix
get_filename_component(LIBHDFS_CMAKE_DIR "${CMAKE_CURRENT_LIST_FILE}" PATH)
get_filename_component(LIBHDFS_CMAKE_DIR "${LIBHDFS_CMAKE_DIR}" PATH)
get_filename_component(LIBHDFS_CMAKE_DIR "${LIBHDFS_CMAKE_DIR}" PATH)
get_filename_component(LIBHDFS_CMAKE_DIR "${LIBHDFS_CMAKE_DIR}" PATH)

# Set variables for library location
set(LIBHDFS_INCLUDE_DIRS "${LIBHDFS_CMAKE_DIR}/include")
set(LIBHDFS_LIBRARIES hdfs)

# Check if the header file exists
if(NOT EXISTS "${LIBHDFS_INCLUDE_DIRS}/hdfs.h")
    message(FATAL_ERROR "libhdfs header file not found at ${LIBHDFS_INCLUDE_DIRS}/hdfs.h")
endif()

# Create imported target
if(NOT TARGET libhdfs::libhdfs)
    add_library(libhdfs::libhdfs SHARED IMPORTED)
    set_target_properties(libhdfs::libhdfs PROPERTIES
        IMPORTED_LOCATION "${LIBHDFS_CMAKE_DIR}/lib/libhdfs.so"
        INTERFACE_INCLUDE_DIRECTORIES "${LIBHDFS_INCLUDE_DIRS}"
    )
endif()

# Set found flag
set(LIBHDFS_FOUND TRUE)

# Report results
if(NOT LIBHDFS_FIND_QUIETLY)
    message(STATUS "Found libhdfs: ${LIBHDFS_LIBRARIES}")
    message(STATUS "libhdfs include dirs: ${LIBHDFS_INCLUDE_DIRS}")
endif()