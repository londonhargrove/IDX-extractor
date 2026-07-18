# Makefile
# Build system for compiling this project on POSIX systems.
#
# The original source code was created by `Vercingetorix`. Later, Tellos
# Athenaios made several improvements, and I have updated and maintained it
# further. This project has mostly been a fun way to experiment with C++ for
# the first time.
#
# -- London Hargrove

# Compiler detection
gpp = $(shell which g++)
mingw_i586 = $(shell which i586-mingw32msvc-g++)
mingw_i686 = $(shell which i686-w64-mingw32-g++)
mingw_amd64 = $(shell which x86_64-w64-mingw32-g++)

# Build settings
SRC = src/main.cpp src/idx.cpp src/shared.cpp
OUT = bin/xidx
CFLAGS = -Wall -Os -s
STATICS= -static-libgcc -static-libstdc++

build : bin $(SRC)
ifneq ($(gpp),)
	$(gpp) $(CFLAGS) $(SRC) -o $(OUT)
else
	@echo "Skipping compiler: G++ (Native)"
endif
ifneq "$(mingw_amd64)" ""
	$(mingw_amd64) $(CFLAGS) $(STATICS) $(SRC) -o $(OUT)_amd64.exe
else
	@echo "Skipping compiler: (MinGW 64bit AMD64)"
endif

ifneq "$(mingw_i686)" ""
ifeq "$(mingw_i586)" ""
	$(mingw_i686) $(CFLAGS) $(STATICS) $(SRC) -o $(OUT)_x86.exe
else
	@echo "Skipping compiler: (MinGW 32bit i686). Using i586 instead."
endif
else
	@echo "Skipping compiler: (MinGW 32bit i686)"
endif

ifneq "$(mingw_i586)" ""
	$(mingw_i586) $(CFLAGS) $(STATICS) $(SRC) -o $(OUT)_x86.exe
else
	@echo "Skipping compiler: (MinGW 32bit i586)"
endif

bin :
	mkdir -p bin

clean :
	rm -rf bin
