# M01: Toolchain and Build Pipeline

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 3 weeks (pending pilot) |
| Workload | 45 hours, 15 per week (estimate) |
| Platform | Linux x86-64 |
| Language | C++23 |
| Last reviewed | 1 January 2027 |

## Purpose

Establish how C++ source becomes a Linux executable, and how to build, inspect and troubleshoot it. This sets the build practice for the rest of Wireframe.

## Learning Outcomes

Learners can:

1. Explain the roles of the compiler driver, preprocessor, compiler, assembler, linker, build system and build executor.
2. Describe and inspect the compilation pipeline.
3. Build multi-file C++23 programs with Clang and GCC.
4. Write GNU Make rules with automatic header dependency tracking.
5. Build C++ projects with CMake and Ninja.
6. Build C++ projects with Meson and Ninja.
7. Create and inspect static libraries, shared libraries and ELF files.
8. Diagnose build failures.
9. Compare Debug and Release builds.
10. Distinguish hosted from freestanding compilation.

| Programme outcome | Learning outcomes |
| --- | --- |
| PO1: Linux software in modern C++ | 1–7 |
| PO5: Debugging and observability | 2, 7, 8 |
| PO7: Testing, measurement and documentation | 3–10 |

## Prerequisites

- Completion of the Foundation Pathway (`module-00`)
- A **Competent** decision for all 28 foundation competencies

## Scope

**Included:** compilation and linking, GNU Make, CMake, Meson, Ninja, libraries, ELF inspection, runtime library loading, build configurations, build diagnostics, reproducibility and freestanding concepts.

**Excluded:** debugger and sanitizer workflows, compiler or linker construction, kernel and bootloader development, cross-compilation, packaging, CI/CD and performance profiling.

## Technical Content

### Tool Roles

| Role | Primary | Also required |
| --- | --- | --- |
| Compiler | Clang | GCC (compatibility) |
| Build system | CMake | Meson (comparison) |
| Build tool | Ninja | GNU Make (foundation) |

Tool versions are defined in `tooling/versions.env`. Environment rules are in `LABORATORY.md`.

### Compilation Pipeline

```bash
clang++ -std=c++23 -E main.cpp -o main.ii   # preprocess
clang++ -std=c++23 -S main.cpp -o main.s    # compile to assembly
clang++ -std=c++23 -c main.cpp -o main.o    # assemble to object
clang++ main.o -o application               # link
```

Cover translation units, declarations and definitions, include guards, undefined references and multiple definitions.

### GNU Make

Recipe lines must start with a tab.

```make
CXX := clang++
BUILD_DIR := build
CPPFLAGS := -Iinclude
CXXFLAGS := -O0 -g
REQUIRED := -std=c++23 -Wall -Wextra -Wpedantic -MMD -MP

OBJECTS := $(BUILD_DIR)/main.o $(BUILD_DIR)/calculator.o
TARGET := $(BUILD_DIR)/application

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BUILD_DIR)/%.o: src/%.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(REQUIRED) $(CXXFLAGS) -c $< -o $@

-include $(OBJECTS:.o=.d)

clean:
	rm -rf $(BUILD_DIR)
```

Use a separate directory for each configuration:

```bash
make BUILD_DIR=build/debug
make BUILD_DIR=build/release CXXFLAGS="-O2 -DNDEBUG"
```

### CMake and Ninja

CMake generates build instructions; Ninja executes them.

```cmake
cmake_minimum_required(VERSION 3.20)
project(wireframe_m01 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
add_compile_options(-Wall -Wextra -Wpedantic)

add_library(calc_static STATIC src/calculator.cpp)
add_library(calc_shared SHARED src/calculator.cpp)
target_include_directories(calc_static PUBLIC include)
target_include_directories(calc_shared PUBLIC include)

add_executable(app_static src/main.cpp)
target_link_libraries(app_static PRIVATE calc_static)

add_executable(app_shared src/main.cpp)
target_link_libraries(app_shared PRIVATE calc_shared)
```

```bash
cmake -S . -B build/debug -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_BUILD_TYPE=Debug
cmake --build build/debug
```

Repeat with `Release`, and with `g++`, each in its own build directory.

### Meson and Ninja

```meson
project('wireframe-m01', 'cpp',
  default_options: ['cpp_std=c++23', 'warning_level=3',
                    'b_ndebug=if-release'])

inc = include_directories('include')
calc_static = static_library('calc_static', 'src/calculator.cpp',
  include_directories: inc)
calc_shared = shared_library('calc_shared', 'src/calculator.cpp',
  include_directories: inc)

executable('app_static', 'src/main.cpp',
  include_directories: inc, link_with: calc_static)
executable('app_shared', 'src/main.cpp',
  include_directories: inc, link_with: calc_shared)
```

```bash
CXX=clang++ meson setup build/meson-debug --buildtype=debug
meson compile -C build/meson-debug
```

Repeat with `--buildtype=release` in a separate directory.

### Libraries and ELF

Use `file`, `ar`, `nm`, `readelf` and `objdump`. Cover symbols, relocations, search paths, SONAME, RUNPATH and dynamic dependencies. Use `ldd` only on binaries you built; `readelf -d` inspects without executing.

### Hosted and Freestanding

Cover startup and runtime assumptions, standard-library availability and linking requirements. Compiling freestanding code does not provide a runtime.

## Practical Work

All practicals are mandatory. Reuse one small multi-file project throughout.

### P01: Compilation Pipeline (4 hours)

Produce each pipeline output and build with both compilers. Introduce one compilation and one linking failure.

- [ ] Both builds run.
- [ ] Each stage and its output is explained.
- [ ] Both failures are corrected without suppressing diagnostics.
- [ ] Compiler versions, standard library, linker and observed differences are recorded.

### P02: GNU Make (6 hours)

Write the Makefile and introduce one dependency or rule failure.

- [ ] A second, unchanged build does nothing.
- [ ] A source change rebuilds only its object and the executable.
- [ ] A header change rebuilds its dependants.
- [ ] `clean` removes only generated files.
- [ ] The failure is diagnosed and corrected.

### P03: CMake and Ninja (9 hours)

Build the executable and library targets. Introduce one configuration failure.

- [ ] Debug and Release builds run.
- [ ] Clang and GCC builds pass the same execution checks.
- [ ] Source and header changes trigger the expected incremental rebuilds.
- [ ] `build.ninja` and compiler commands are inspected.
- [ ] The failure is diagnosed and corrected.

### P04: Meson and Ninja (5 hours)

Build the equivalent project. Introduce one configuration failure.

- [ ] Debug and Release builds run.
- [ ] Source and header changes trigger the expected incremental rebuilds.
- [ ] `build.ninja` and compiler commands are inspected.
- [ ] The failure is diagnosed and corrected.
- [ ] Differences from CMake are explained.

### P05: Static and Shared Libraries (16 hours)

Build and link both library types with Make, CMake and Meson. Introduce one runtime library-loading failure.

- [ ] All three workflows produce working static and shared-linked executables.
- [ ] Archive members, symbols, relocations and dynamic sections are inspected.
- [ ] The loading failure is diagnosed and corrected.
- [ ] Static and shared linking are explained.

### P06: Configurations and Freestanding (5 hours)

Compare Debug and Release commands and binaries. Then compile a freestanding source file with `-ffreestanding` and link with `-nostdlib`.

- [ ] Optimisation and debug-information differences are explained.
- [ ] The missing `_start` diagnostic and link exit status are recorded. The link may succeed with a warning; do not run the output.
- [ ] The link is repeated with `-Wl,--fatal-warnings` and fails.
- [ ] Possible compiler-generated calls to `memcpy`, `memmove`, `memset` and `memcmp` are explained.
- [ ] No kernel, bootloader or custom runtime is required.

## Deliverables

| ID | Deliverable | Source |
| --- | --- | --- |
| D01 | Version-controlled source and build files | P01–P05 |
| D02 | Pipeline outputs and explanation | P01 |
| D03 | Build commands and incremental-build evidence | P02–P05 |
| D04 | ELF and library inspection report | P05 |
| D05 | Configuration and freestanding report | P06 |
| D06 | Failure record: diagnostic, cause, fix, verification | P01–P05 |

## Exit Criteria

- [ ] All practical criteria are met.
- [ ] All deliverables are submitted.
- [ ] A fresh clone builds and runs using only the documented commands and approved environment. Bit-for-bit identical output is not required.
- [ ] The learner can explain and demonstrate the work independently.
- [ ] No failed or skipped check is recorded as passed.

## Open Items

- Pilot the 45-hour estimate and confirm 15 hours per week is realistic.
- Confirm tool pins, including a Meson version that supports `cpp_std=c++23`.
- Verify the examples and freestanding link behaviour in the approved environment.

## References

Match documentation to the pinned tool versions.

- [WG21 N4950: C++23 working draft](https://wg21.link/N4950)
- [Clang documentation](https://clang.llvm.org/docs/)
- [GCC documentation](https://gcc.gnu.org/onlinedocs/)
- [GNU Make manual](https://www.gnu.org/software/make/manual/)
- [CMake documentation](https://cmake.org/cmake/help/v4.5/)
- [Meson documentation](https://mesonbuild.com/)
- [Ninja manual](https://ninja-build.org/manual.html)
- [GNU Binutils documentation](https://sourceware.org/binutils/docs/)
- [ELF gABI](https://gabi.xinuos.com/)
