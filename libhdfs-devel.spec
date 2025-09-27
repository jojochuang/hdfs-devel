# RPM spec file for libhdfs-devel package
# Development package for HDFS C library

Name:           libhdfs-devel
Version:        1.0.0
Release:        1%{?dist}
Summary:        Development files for HDFS C library (libhdfs)
License:        ASL 2.0
URL:            https://github.com/jojochuang/hdfs-devel
Source0:        %{name}-%{version}.tar.gz

BuildArch:      noarch
BuildRequires:  pkgconfig

# Depends on the runtime package
Requires:       libhdfs

%description
This package contains the header files and development utilities needed
for developing applications that use the HDFS C library (libhdfs).
It provides the hdfs.h header file and pkg-config support for easy
integration into build systems.

%prep
%setup -q

%build
# Nothing to build, this is a header-only development package

%install
rm -rf %{buildroot}

# Install header file
install -d %{buildroot}%{_includedir}
install -m 644 hdfs.h %{buildroot}%{_includedir}/

# Install pkg-config file
install -d %{buildroot}%{_libdir}/pkgconfig
install -m 644 libhdfs.pc %{buildroot}%{_libdir}/pkgconfig/

# Install CMake files
install -d %{buildroot}%{_libdir}/cmake/libhdfs
install -m 644 libhdfsConfig.cmake %{buildroot}%{_libdir}/cmake/libhdfs/
install -m 644 libhdfsConfigVersion.cmake %{buildroot}%{_libdir}/cmake/libhdfs/

%clean
rm -rf %{buildroot}

%files
%{_includedir}/hdfs.h
%{_libdir}/pkgconfig/libhdfs.pc
%{_libdir}/cmake/libhdfs/libhdfsConfig.cmake
%{_libdir}/cmake/libhdfs/libhdfsConfigVersion.cmake

%changelog
* Fri Sep 27 2024 RPM Builder <builder@example.com> - 1.0.0-1
- Initial package for libhdfs development files
- Includes hdfs.h header file
- Adds pkg-config support
- Adds CMake configuration files