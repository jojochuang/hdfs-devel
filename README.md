# libhdfs-devel RPM Package

This repository contains the RPM packaging files for the libhdfs development package.

## Package Contents

This development package provides:

- **Header file**: `hdfs.h` - The main C header for HDFS API
- **pkg-config file**: `libhdfs.pc` - For easy integration with build systems
- **CMake support**: Configuration files for CMake-based projects

## Files

### RPM Specification
- `libhdfs-devel.spec` - RPM spec file for building the package

### Installation Files
- `hdfs.h` - HDFS C API header file
- `libhdfs.pc` - pkg-config file for compiler/linker flags
- `libhdfsConfig.cmake` - CMake configuration file
- `libhdfsConfigVersion.cmake` - CMake version compatibility file

### Build Support
- `Makefile` - Installation helper and verification tools

## Installation

The RPM package installs files to these standard locations:

```
/usr/include/hdfs.h                           # Header file
/usr/lib/pkgconfig/libhdfs.pc                 # pkg-config file
/usr/lib/cmake/libhdfs/libhdfsConfig.cmake    # CMake config
/usr/lib/cmake/libhdfs/libhdfsConfigVersion.cmake  # CMake version
```

## Usage

### With pkg-config
```bash
# Get compiler flags
pkg-config --cflags libhdfs

# Get linker flags  
pkg-config --libs libhdfs

# Use in Makefile
CFLAGS += $(shell pkg-config --cflags libhdfs)
LIBS += $(shell pkg-config --libs libhdfs)
```

### With CMake
```cmake
find_package(libhdfs REQUIRED)
target_link_libraries(your_target libhdfs::libhdfs)
```

### Manual compilation
```bash
gcc -I/usr/include your_program.c -lhdfs -o your_program
```

## Dependencies

This development package requires:
- `libhdfs` (runtime library) - provided separately

## Building the RPM

```bash
# Build the RPM package
rpmbuild -ba libhdfs-devel.spec

# Or use mock for clean builds
mock --rebuild libhdfs-devel.spec
```

## Verification

Run the included tests:
```bash
make verify        # Verify all files and syntax
make test-paths    # Show installation paths
```

## License

Apache License 2.0 - Same as the HDFS project.