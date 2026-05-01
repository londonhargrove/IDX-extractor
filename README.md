XIDX Extractor

XIDX Extractor is a command-line utility for assembling and disassembling IDX/DAT archive pairs. These formats are commonly used in legacy game engines to store compressed audio and animation data.

This project is a modernized continuation of the original tool, with improvements for compatibility, maintainability, and cross-platform support.

Features
Extract IDX/DAT archives
Create new IDX/DAT packs
List archive contents
Support for sound packs
Cross-platform (Linux, Windows, POSIX environments)
Minimal dependencies

Supported Games:
Rome: Total War
Medieval II: Total War
Other legacy engines using IDX/DAT archive structures

Installation

Prebuilt Binaries

At some point prebuild Binaries are comeing, at when they do simply,
Download the latest release and extract the archive. Available binaries:

xidx – Linux (AMD64)
xidx_x86.exe – Windows (32-bit)
xidx_amd64.exe – Windows (64-bit)

Add the executable to your system PATH for easier use.

From Source (The only way at the moment)
make

Requirements:

GCC / G++
(Optional) MinGW for Windows cross-compilation

Usage
Basic Examples
# Extract archive
xidx -x music.idx

# List contents
xidx -t music.idx > files.txt

# Create archive
xidx -c -f new.idx < files.txt
Common Workflow
Extract archive
Modify files
Repack using original file list
xidx -t pack.idx > files.txt
xidx -c -f pack.idx < files.txt

Command Reference
Option	Description
-x	Extract archive
-c	Create archive
-t	List contents
-f	Output filename
-a	Animation packs
-s	Skeleton packs
-m	Medieval II format
-b	Toggle .bin suffix
-v	Verbose output
--help	Show help
Building from Source

The project includes a Makefile with support for:

Native builds Linux
Cross-compilation (Windows via MinGW)
make        # Build
make clean  # Clean build files

History / Credits
Original author: Vercingetorix (2004–2005)
https://www.twcenter.net/resources/idx-extractor.32/
Linux port and updates: Europa Barbarorum Team (2011–2012)
https://www.twcenter.net/threads/return-of-xidx-with-bug-fixes-and-updates-for-m2tw.488988/
Windows bat:Withwnar
https://www.twcenter.net/threads/soundextractor-v1-2.542796/

Modern updates: London Hargrove
https://github.com/londonhargrove/IDX-extractor

License
See LICENSE for details.
