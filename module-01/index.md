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

Establish how C++ source becomes a Linux executable, and how to build, inspect and troubleshoot it. This module establishes the build practices used throughout Wireframe.

## Learning Outcomes

Learners can:

1. Explain the roles of the compiler driver, preprocessor, compiler, assembler, linker, build system and build executor.
2. Describe and inspect the compilation pipeline.
3. Build multi-file C++23 programs with Clang and GCC.
4. Write GNU Make rules with automatic header dependency tracking.
5. Build C++ projects with CMake and Ninja.
6. Build C++ projects with Meson and Ninja.
7. Create and inspect static libraries, shared libraries and ELF files.
8. Diagnose build and library-loading failures.
9. Compare Debug and Release builds.
10. Distinguish hosted from freestanding compilation.

| Programme outcome | Learning outcomes |
| --- | --- |
| PO1: Linux software in modern C++ | 1–7 |
| PO5: Debugging and observability | 2, 7, 8 |
| PO7: Testing, measurement and documentation | 3–10 |

## Prerequisites

- Completion of the Foundation Pathway (`module-00`).
- A **Competent** decision for all 28 foundation competencies.

## Scope

**Included:** compilation and linking, GNU Make, CMake, Meson, Ninja, libraries, ELF inspection, runtime library loading, build configurations, build diagnostics, reproducibility and freestanding concepts.

**Excluded:** debugger and sanitizer workflows, compiler or linker construction, kernel and bootloader development, cross-compilation, packaging, CI/CD and performance profiling.

## Technical Content

### Tool Roles

| Role | Primary | Also required |
| --- | --- | --- |
| Compiler | Clang | GCC (compatibility) |
| Build system | CMake | Meson (comparison) |
| Build executor | Ninja | GNU Make (foundation) |

Tool versions are defined in `tooling/versions.env`. Environment requirements and validation rules are defined in `LABORATORY.md`.

### Compilation Pipeline

Run the compilation pipeline with both compilers. Keep each compiler's outputs separate.

Clang:

```bash
mkdir -p build/pipeline/clang

clang++ -std=c++23 -E main.cpp \
  -o build/pipeline/clang/main.ii

clang++ -std=c++23 -S main.cpp \
  -o build/pipeline/clang/main.s

clang++ -std=c++23 -c main.cpp \
  -o build/pipeline/clang/main.o

clang++ build/pipeline/clang/main.o \
  -o build/pipeline/clang/application
```

GCC:

```bash
mkdir -p build/pipeline/gcc

g++ -std=c++23 -E main.cpp \
  -o build/pipeline/gcc/main.ii

g++ -std=c++23 -S main.cpp \
  -o build/pipeline/gcc/main.s

g++ -std=c++23 -c main.cpp \
  -o build/pipeline/gcc/main.o

g++ build/pipeline/gcc/main.o \
  -o build/pipeline/gcc/application
```

Cover:

- Translation units.
- Declarations and definitions.
- Header inclusion and include guards.
- Preprocessing and macro expansion.
- Assembly generation.
- Object-file generation.
- Linking and executable generation.
- Undefined references and multiple definitions.

### GNU Make

Recipe lines must start with a tab.

The initial Makefile builds a multi-file executable and tracks header dependencies.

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

Extend the Makefile for P05 to produce static and shared libraries.

```make
LIB_STATIC := $(BUILD_DIR)/libcalc.a
LIB_SHARED := $(BUILD_DIR)/libcalc.so

all: $(BUILD_DIR)/app_static $(BUILD_DIR)/app_shared

$(BUILD_DIR)/pic/%.o: src/%.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(REQUIRED) $(CXXFLAGS) -fPIC -c $< -o $@

$(LIB_STATIC): $(BUILD_DIR)/calculator.o
	$(AR) rcs $@ $^

$(LIB_SHARED): $(BUILD_DIR)/pic/calculator.o
	$(CXX) -shared $(LDFLAGS) $^ -o $@

$(BUILD_DIR)/app_static: $(BUILD_DIR)/main.o $(LIB_STATIC)
	$(CXX) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BUILD_DIR)/app_shared: $(BUILD_DIR)/main.o $(LIB_SHARED)
	$(CXX) $(LDFLAGS) $< -L$(BUILD_DIR) -lcalc \
		-Wl,-rpath,'$$ORIGIN' $(LDLIBS) -o $@

-include $(BUILD_DIR)/pic/calculator.d
```

Use separate build directories for Debug and Release. Do not reuse object files across configurations.

```bash
make BUILD_DIR=build/make-debug \
  CXXFLAGS="-O0 -g"

make BUILD_DIR=build/make-release \
  CXXFLAGS="-O2 -DNDEBUG"
```

Build the executable and both library-linked targets in each configuration. Verify that changing configurations does not reuse objects from another build directory.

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

Configure and build Debug with Clang:

```bash
cmake -S . -B build/cmake-clang-debug -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=Debug

cmake --build build/cmake-clang-debug
```

Configure and build Release with Clang:

```bash
cmake -S . -B build/cmake-clang-release -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=Release

cmake --build build/cmake-clang-release
```

Configure and build Debug with GCC:

```bash
cmake -S . -B build/cmake-gcc-debug -G Ninja \
  -DCMAKE_CXX_COMPILER=g++ \
  -DCMAKE_BUILD_TYPE=Debug

cmake --build build/cmake-gcc-debug
```

Configure and build Release with GCC:

```bash
cmake -S . -B build/cmake-gcc-release -G Ninja \
  -DCMAKE_CXX_COMPILER=g++ \
  -DCMAKE_BUILD_TYPE=Release

cmake --build build/cmake-gcc-release
```

Use separate build directories for each compiler and configuration.

### Meson and Ninja

Use the following `meson.build` configuration:

```meson
project('wireframe-m01', 'cpp',
  default_options: [
    'cpp_std=c++23',
    'warning_level=3',
    'b_ndebug=if-release',
  ],
)

inc = include_directories('include')

calc_static = static_library(
  'calc_static',
  'src/calculator.cpp',
  include_directories: inc,
)

calc_shared = shared_library(
  'calc_shared',
  'src/calculator.cpp',
  include_directories: inc,
)

executable(
  'app_static',
  'src/main.cpp',
  include_directories: inc,
  link_with: calc_static,
)

executable(
  'app_shared',
  'src/main.cpp',
  include_directories: inc,
  link_with: calc_shared,
)
```

Configure and build Debug with Clang:

```bash
CXX=clang++ meson setup build/meson-clang-debug \
  --buildtype=debug

meson compile -C build/meson-clang-debug
```

Configure and build Release with Clang:

```bash
CXX=clang++ meson setup build/meson-clang-release \
  --buildtype=release

meson compile -C build/meson-clang-release
```

Configure and build Debug with GCC:

```bash
CXX=g++ meson setup build/meson-gcc-debug \
  --buildtype=debug

meson compile -C build/meson-gcc-debug
```

Configure and build Release with GCC:

```bash
CXX=g++ meson setup build/meson-gcc-release \
  --buildtype=release

meson compile -C build/meson-gcc-release
```

Use separate build directories for each compiler and configuration.

### Libraries and ELF

Use `file`, `ar`, `nm`, `readelf` and `objdump` to inspect generated artifacts.

Cover:

- Static archives and archive members.
- Defined and undefined symbols.
- Relocations.
- ELF architecture and file type.
- Dynamic dependencies and `NEEDED` entries.
- SONAME and runtime search paths.
- `RUNPATH` and shared-library loading.
- Differences between static and dynamic linking.

Use `ldd` only on binaries built within the approved laboratory environment. Use `readelf -d` to inspect dynamic-section metadata without executing the binary.

### Hosted and Freestanding

Cover startup and runtime assumptions, standard-library availability and linking requirements.

Distinguish between:

- Hosted compilation, which uses the platform's normal application runtime.
- Freestanding compilation, which does not assume the complete hosted C++ environment.

Compiling freestanding code does not provide startup code, a runtime implementation or a bootable system.

## Practical Work

All practicals are mandatory. Reuse one small multi-file project throughout the module.

### P01: Compilation Pipeline (4 hours)

Produce each pipeline output and build the project with both compilers. Introduce one compilation failure and one linking failure.

- [ ] Clang and GCC builds run successfully.
- [ ] Each pipeline stage and its output is explained.
- [ ] Both failures are corrected without suppressing diagnostics.
- [ ] Compiler versions, standard library, linker and observed differences are recorded.

### P02: GNU Make (6 hours)

Write the Makefile and introduce one dependency or rule failure.

- [ ] A second, unchanged build performs no unnecessary compilation or linking.
- [ ] A source change rebuilds its object and the executable.
- [ ] A header change rebuilds its dependent objects and the executable.
- [ ] `clean` removes only generated files.
- [ ] The introduced failure is diagnosed and corrected.

### P03: CMake and Ninja (9 hours)

Build the executable and library targets with CMake and Ninja. Introduce one configuration failure.

- [ ] Debug and Release builds run.
- [ ] Clang and GCC builds pass the same execution checks.
- [ ] Source and header changes trigger the expected incremental rebuilds.
- [ ] `build.ninja` and compiler commands are inspected.
- [ ] The introduced failure is diagnosed and corrected.

### P04: Meson and Ninja (5 hours)

Build the equivalent project with Meson and Ninja. Introduce one configuration failure.

- [ ] Debug and Release builds run.
- [ ] Clang and GCC builds pass the same execution checks.
- [ ] Source and header changes trigger the expected incremental rebuilds.
- [ ] `build.ninja` and compiler commands are inspected.
- [ ] The introduced failure is diagnosed and corrected.
- [ ] Differences from CMake are explained.

### P05: Static and Shared Libraries (16 hours)

Build and link both library types with Make, CMake and Meson.

For Make, build Debug and Release in separate directories:

```bash
make BUILD_DIR=build/make-debug \
  CXXFLAGS="-O0 -g"

make BUILD_DIR=build/make-release \
  CXXFLAGS="-O2 -DNDEBUG"
```

Confirm that both configurations produce working static and shared-linked executables.

In the Make Debug build, move `libcalc.so` so that `app_shared` fails to load. Diagnose the failure using the loader error and `readelf -d`, then restore the library.

- [ ] All three build workflows produce working static and shared-linked executables.
- [ ] Make Debug and Release builds use separate build directories and objects.
- [ ] Archive members, symbols, relocations and dynamic sections are inspected.
- [ ] The shared-linked executable's `NEEDED` and `RUNPATH` entries are identified and explained.
- [ ] The loading failure is diagnosed and corrected.
- [ ] Static and shared linking are explained.

### P06: Configurations and Freestanding (5 hours)

Compare Debug and Release commands and binaries. Then compile a freestanding source file with `-ffreestanding` and attempt to link it with `-nostdlib`.

- [ ] Optimisation and debug-information differences are explained.
- [ ] The missing `_start` diagnostic and link exit status are recorded. The link may succeed with a warning; do not run the output.
- [ ] The link is repeated with `-Wl,--fatal-warnings` and its failure is recorded.
- [ ] Possible compiler-generated calls to `memcpy`, `memmove`, `memset` and `memcmp` are explained.
- [ ] No kernel, bootloader, boot image or custom runtime is required.

## Deliverables

| ID | Deliverable (source) | Acceptance criteria |
| --- | --- | --- |
| D01 | Source and build files (P01–P05) | A fresh clone builds and runs all targets using documented commands. No generated files are committed. |
| D02 | Pipeline outputs (P01) | Each output has its command and pipeline stage. Compiler driver, preprocessor, compiler, assembler and linker roles are explained. |
| D03 | Build evidence (P02–P05) | Logs for Make, CMake and Meson show no-op, source-change and header-change builds. Build-system and executor roles are explained. |
| D04 | ELF report (P05) | `file`, `ar`, `nm` and `readelf` output identifies architecture, file type, defined and undefined symbols, and a relocation. `readelf -d` output from the shared-linked executable identifies and explains its `NEEDED` and `RUNPATH` entries. |
| D05 | Configuration and freestanding report (P06) | Debug and Release flags and debug sections are compared. Both `-nostdlib` link attempts, their exit statuses and diagnostics are recorded and explained. |
| D06 | Failure record (P01–P05) | Each introduced failure has its command, diagnostic, cause, fix and successful rerun. |

## Outcome Traceability

| Learning outcome | Practical | Evidence |
| --- | --- | --- |
| 1. Tool roles | P01–P04 | D02, D03 |
| 2. Compilation pipeline | P01 | D02 |
| 3. Clang and GCC builds | P01, P03, P04 | D01, D03 |
| 4. GNU Make | P02 | D01, D03 |
| 5. CMake and Ninja | P03 | D01, D03 |
| 6. Meson and Ninja | P04 | D01, D03 |
| 7. Libraries and ELF | P05 | D04 |
| 8. Failure diagnosis | P01–P05 | D06 |
| 9. Debug and Release | P02–P06 | D03, D05 |
| 10. Hosted and freestanding | P06 | D05 |

## Exit Criteria

- [ ] All practical and deliverable acceptance criteria are met.
- [ ] A fresh clone builds and runs in the approved environment.
- [ ] The learner can explain and demonstrate the work independently.
- [ ] Build configurations and compiler workflows are reproducible.
- [ ] No failed or skipped check is recorded as passed.

Bit-for-bit identical build output is not required.

## Open Items

- Pilot the 45-hour estimate and confirm that 15 hours per week is realistic.
- Validate the pinned tools, examples and freestanding link behaviour in the approved environment.
- Review the module after the pilot and update the workload estimate if necessary.

## References

Use documentation corresponding to the pinned tool versions.

- [WG21 N4950: C++23 working draft](https://wg21.link/N4950)
- [Clang documentation](https://clang.llvm.org/docs/)
- [GCC documentation](https://gcc.gnu.org/onlinedocs/)
- [GNU Make manual](https://www.gnu.org/software/make/manual/)
- [CMake documentation](https://cmake.org/cmake/help/v4.5/)
- [Meson documentation](https://mesonbuild.com/)
- [Ninja manual](https://ninja-build.org/manual.html)
- [GNU Binutils documentation](https://sourceware.org/binutils/docs/)
- [ELF gABI](https://gabi.xinuos.com/)
