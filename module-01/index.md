# M01 — Toolchain and Build Pipeline

| Field | Value |
|---|---|
| Module | M01 |
| Stage | 1 — Meet the Machine |
| Duration | 3 weeks |
| Workload | 45 hours |
| Weekly commitment | 15 hours |
| Primary platform | Linux x86-64 |
| Language standard | C++23 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Primary build system | CMake |
| Alternative build system | Meson |
| Primary build executor | Ninja |
| Additional build tool | GNU Make |
| Status | Proposed |

## 1. Purpose

This module establishes the toolchain and build-system knowledge required to develop, compile, link and inspect C++ software on Linux.

Learners will understand how source files become executable programs, how compilers and linkers participate in that process, and how build systems manage dependencies and repeatable builds.

The module introduces three build workflows:

- GNU Make for understanding and writing explicit build rules.
- CMake with Ninja for configuring and generating a modern build.
- Meson with Ninja as an alternative build-system workflow.

Clang is the primary compiler. GCC provides a compatibility check.

The module establishes the build practices used throughout the remaining Wireframe programme.

## 2. Learning Outcomes

By the end of this module, learners should be able to:

1. Explain the roles of compilers, assemblers, linkers, build systems and build executors.
2. Describe the C++ compilation pipeline, including preprocessing, compilation, assembly and linking.
3. Compile and link multi-file C++23 programs using Clang and GCC.
4. Write and maintain GNU Make build rules, including header dependency tracking.
5. Configure and build C++ projects using CMake and Ninja.
6. Configure and build C++ projects using Meson and Ninja.
7. Create and inspect static and shared libraries and identify relevant ELF properties.
8. Diagnose common build failures and explain the differences between Debug, Release, hosted and freestanding compilation.

## 3. Prerequisites

Learners must have completed the foundation pathway in `module-00`.

Required competencies include:

- Basic C++ syntax and program structure.
- Functions, classes and basic object-oriented programming.
- Header files and source files.
- Basic use of the Linux terminal.
- Filesystem navigation and file permissions.
- Basic command-line compilation.
- Basic Git operations.
- Ability to read compiler diagnostics and investigate errors.

Learners should be comfortable working independently in a Linux environment.

## 4. Scope

### Included

- Linux development toolchain components.
- Clang and GCC compiler usage.
- C++23 compilation.
- Preprocessing, compilation, assembly and linking.
- Translation units and header dependencies.
- GNU Make.
- CMake.
- Meson.
- Ninja.
- Static and shared libraries.
- ELF inspection.
- Build configurations.
- Build diagnostics and reproducibility.
- Hosted and freestanding compilation concepts.

### Excluded

- Advanced compiler construction.
- Writing a compiler or linker.
- Linux kernel development.
- Kernel compilation and booting.
- Cross-compilation toolchain construction.
- Advanced packaging and distribution engineering.
- Continuous integration platform administration.
- Advanced optimisation and performance profiling.

These topics may be introduced in later modules where they support programme outcomes.

## 5. Technical Content

### 5.1 Toolchain Components

Understand the responsibilities and relationships of the main development tools.

| Component | Responsibility |
|---|---|
| Compiler | Translates source code into lower-level representations or machine code |
| Preprocessor | Processes directives and expands macros and included headers |
| Assembler | Produces object files from assembly instructions |
| Linker | Combines object files and libraries into executable or shared objects |
| Build system | Describes targets, dependencies and build rules |
| Build executor | Executes the generated build instructions |
| Debugger | Inspects program execution and investigates failures |
| Binary inspection tools | Examine object files, executables and libraries |

Identify the roles of Clang, GCC, GNU Binutils, GNU Make, CMake, Meson and Ninja.

### 5.2 Compiler Fundamentals

Use Clang as the primary compiler and GCC for compatibility checks.

Understand:

- Compiler selection and version inspection.
- Language-standard selection.
- Compiler options.
- Include directories.
- Preprocessor definitions.
- Warning levels.
- Object-file generation.
- Linking.
- Compiler diagnostics.
- Exit status and build failures.

Use C++23 explicitly rather than relying on a compiler's default language standard.

Example:

```bash
clang++ -std=c++23 -Wall -Wextra -Wpedantic -c main.cpp -o main.o
