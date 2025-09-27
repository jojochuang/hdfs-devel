# Makefile for libhdfs-devel package installation
# This demonstrates how the RPM package would install the files

PREFIX ?= /usr
LIBDIR ?= $(PREFIX)/lib
INCLUDEDIR ?= $(PREFIX)/include
PKGCONFIGDIR ?= $(LIBDIR)/pkgconfig
CMAKEDIR ?= $(LIBDIR)/cmake/libhdfs

.PHONY: install install-headers install-pkgconfig install-cmake clean

install: install-headers install-pkgconfig install-cmake

install-headers:
	install -d $(DESTDIR)$(INCLUDEDIR)
	install -m 644 hdfs.h $(DESTDIR)$(INCLUDEDIR)/

install-pkgconfig:
	install -d $(DESTDIR)$(PKGCONFIGDIR)
	install -m 644 libhdfs.pc $(DESTDIR)$(PKGCONFIGDIR)/

install-cmake:
	install -d $(DESTDIR)$(CMAKEDIR)
	install -m 644 libhdfsConfig.cmake $(DESTDIR)$(CMAKEDIR)/
	install -m 644 libhdfsConfigVersion.cmake $(DESTDIR)$(CMAKEDIR)/

clean:
	# Nothing to clean for a development package

# Test installation paths
test-paths:
	@echo "Installation paths:"
	@echo "  Headers: $(INCLUDEDIR)"
	@echo "  pkg-config: $(PKGCONFIGDIR)"
	@echo "  CMake: $(CMAKEDIR)"

# Verify files exist
verify:
	@echo "Verifying package files..."
	@test -f hdfs.h || (echo "ERROR: hdfs.h not found" && exit 1)
	@test -f libhdfs.pc || (echo "ERROR: libhdfs.pc not found" && exit 1)
	@test -f libhdfsConfig.cmake || (echo "ERROR: libhdfsConfig.cmake not found" && exit 1)
	@test -f libhdfsConfigVersion.cmake || (echo "ERROR: libhdfsConfigVersion.cmake not found" && exit 1)
	@echo "All files present."
	
	@echo "Testing pkg-config file..."
	@PKG_CONFIG_PATH=. pkg-config --validate libhdfs || (echo "ERROR: Invalid pkg-config file" && exit 1)
	@echo "pkg-config file is valid."
	
	@echo "Testing RPM spec file..."
	@rpmspec --parse libhdfs-devel.spec >/dev/null || (echo "ERROR: Invalid RPM spec file" && exit 1)
	@echo "RPM spec file is valid."
	
	@echo "All tests passed!"