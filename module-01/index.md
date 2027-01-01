# M01: Toolchain and Build Pipeline

| Field | Value |
|---|---|
| Module | M01 |
| Stage | 1 — Meet the Machine |
| Duration | 3 weeks |
| Estimated workload | 45 hours |
| Planned study time | 15 hours per week |
| Specification status | Proposed |
| Primary language | C++23 |
| Primary platform | Linux x86-64 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Primary build-system generator | CMake |
| Alternative build-system generator | Meson |
| Primary build tool | Ninja |
| Additional build tool | GNU Make |

## 1. Purpose

This module establishes the toolchain and build-system foundations required to develop native Linux software.

Learners investigate how C++ source files become executable programs, how compilers and linkers participate in that process, and how build systems manage dependencies and generated artifacts.

The module introduces three complementary build workflows:

- GNU Make with a handwritten Makefile.
- CMake generating Ninja build files.
- Meson generating Ninja build files.

CMake is the primary build-system generator. Meson provides an alternative approach for comparison. GNU Make introduces direct build automation and dependency management.

Learners use Clang as the primary compiler and GCC to verify compiler compatibility.

The practical work uses one small, multi-file C++ project throughout the module. Learners progressively extend it to produce object files, static libraries, shared libraries, and executable programs.

The module also introduces hosted and freestanding C++ compilation to establish an understanding of the boundary between compiler-generated code, the C++ runtime, and operating-system-provided services.

## 2. Learning Outcomes

By the end of this module, learners should be able to:

1. Explain the C++ compilation pipeline, including preprocessing, compilation, assembly, and linking.
2. Compile and link a multi-file C++23 project using Clang and GNU Make.
3. Configure and build a C++23 project using CMake and Ninja.
4. Configure and build the same project using Meson and Ninja, and explain the differences between the build-system approaches.
5. Produce and inspect object files, static libraries, shared libraries, and ELF executables.
6. Compare Debug and Release build configurations and verify their compiler and linker settings.
7. Investigate hosted and freestanding C++ compilation, including startup and linking requirements.
8. Verify that a documented build workflow can reproduce the project from a fresh source checkout.

## 3. Prerequisites

Learners should have completed the foundation requirements in `module-00/`.

They should be able to:

- Navigate a Linux filesystem and manage files and directories.
- Use a terminal and execute commands.
- Read and edit text files.
- Understand basic C++ syntax, functions, variables, and header files.
- Use basic Git operations, including cloning a repository and inspecting changes.

No previous experience with CMake, Meson, Ninja, or GNU Make is required.

## 4. Scope

### 4.1 Included

- C++23 compilation on Linux x86-64.
- Clang as the primary compiler.
- GCC as a compatibility compiler.
- Preprocessing, compilation, assembly, and linking.
- Translation units, headers, and object files.
- Static and shared libraries.
- ELF executable and object-file inspection.
- GNU Make and handwritten Makefiles.
- Automatic header dependency generation.
- CMake configuration and generation.
- Meson configuration and generation.
- Ninja build execution.
- Debug and Release configurations.
- Compiler and linker diagnostics.
- Hosted and freestanding compilation.
- Startup and entry-point requirements.
- Fresh-checkout build verification.
- Build documentation and evidence collection.

### 4.2 Excluded

The following subjects belong to later modules or separate learning pathways:

- Linux kernel development.
- Bootloader implementation.
- Operating-system development.
- Cross-compilation and custom target toolchains.
- Detailed ELF loader internals.
- Detailed dynamic linker internals.
- Advanced CMake, Meson, or Make metaprogramming.
- Debugger and sanitizer workflows.
- Profiling and performance optimisation.
- Continuous integration and continuous delivery implementation.
- Compiler construction and LLVM development.

## 5. Toolchain and Build-System Model

The module distinguishes between compilers, build-system generators, and build tools.

| Category | Primary | Also required | Role |
|---|---|---|---|
| C++ compiler | Clang | GCC | Compiles and links C++ programs |
| Build-system generator | CMake | Meson | Describes project builds and generates backend instructions |
| Build tool | Ninja | GNU Make | Executes build instructions and manages target dependencies |

### 5.1 Compiler Policy

Clang is the primary compiler throughout M01.

GCC is used to verify that the project is not unnecessarily dependent on Clang-specific behaviour.

Learners must record compiler versions and inspect the commands used to compile and link the project.

The module does not require equal mastery of both compilers.

### 5.2 Build-System Policy

CMake is the primary build-system generator.

Meson is an alternative used to build the same project and compare configuration, target definitions, and build workflows.

Ninja is the primary build executor for generated builds.

GNU Make is also required. Learners write a Makefile directly to understand targets, prerequisites, recipes, and incremental builds.

These tools have different responsibilities:

- CMake and Meson describe projects and generate backend build instructions.
- Ninja executes generated `build.ninja` instructions.
- GNU Make reads Makefiles and executes their declared rules.

Meson uses Ninja as its default backend in this programme.

### 5.3 Language Standard

All C++ project builds in M01 must use C++23.

The language standard must be explicitly selected and enforced. A build must not silently fall back to an earlier C++ standard.

CMake configuration must enforce:

```cmake
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
```

Meson configuration must specify:

```meson
project(
  'wireframe-m01',
  'cpp',
  default_options : ['cpp_std=c++23']
)
```

The handwritten GNU Makefile must explicitly pass:

```makefile
CXXFLAGS += -std=c++23
```

Learners must inspect the generated compiler commands to verify that the required standard is selected.

If a compiler cannot support the required C++23 features used by the project, the incompatibility must be recorded rather than hidden by changing the language standard.

## 6. Official Repositories and Standards References

The following links provide access to the upstream source repositories and authoritative standards references associated with M01.

Learners are not required to build these tools from source. The repositories are provided for source inspection, version verification, and further investigation of implementation behaviour.

### 6.1 Source Repositories

| Project | Upstream source repository | Purpose |
|---|---|---|
| Clang and LLVM | [llvm/llvm-project](https://github.com/llvm/llvm-project) | Clang compiler and LLVM project sources |
| GCC | [gcc.git](https://gcc.gnu.org/git/gcc.git) | GNU Compiler Collection sources |
| CMake | [cmake/cmake](https://gitlab.kitware.com/cmake/cmake) | CMake upstream source repository |
| Meson | [mesonbuild/meson](https://github.com/mesonbuild/meson) | Meson build-system sources |
| Ninja | [ninja-build/ninja](https://github.com/ninja-build/ninja) | Ninja build-tool sources |
| GNU Make | [make.git](https://git.savannah.gnu.org/cgit/make.git) | GNU Make source repository |

### 6.2 Standards and Specifications

| Standard or specification | Reference | Purpose |
|---|---|---|
| C++ standard | [isocpp.org/std/the-standard](https://isocpp.org/std/the-standard) | Official C++ standard information |
| C++23 working draft N4950 | [wg21.link/N4950](https://wg21.link/N4950) | C++23 language reference |
| System V ABI and ELF | [gabi.xinuos.com/v42](https://gabi.xinuos.com/v42/) | ELF and application binary interface reference |

The C++23 working draft is provided as a technical reference. It does not replace the published ISO C++ standard.

The System V ABI reference provides the background needed to understand the ELF structures inspected in this module.

The approved tool versions and execution environment are defined separately in `LABORATORY.md` and `tooling/versions.env`.
