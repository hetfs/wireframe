# M01 — Toolchains and Build Systems

| Field | Value |
|---|---|
| Stage | Stage 1 — Meet the Machine |
| Duration | 3 weeks |
| Estimated workload | 45 hours |
| Weekly commitment | 15 hours |
| Platform | Linux, x86-64 |
| Language standard | C++23 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Primary build system | CMake |
| Alternative build system | Meson |
| Primary build executor | Ninja |
| Additional build tool | GNU Make |
| Status | Proposed |

## 1. Purpose

M01 introduces the compiler toolchain and build systems used throughout Wireframe.

The module develops an understanding of how C++ source code becomes executable programs on Linux. Learners examine the compilation pipeline, object files, linking, libraries, executable formats, and build dependencies.

Learners implement and build one progressively developed multi-file C++23 project using three workflows:

1. GNU Make with a handwritten Makefile.
2. CMake with Ninja.
3. Meson with Ninja.

The practical work establishes a reproducible foundation for subsequent modules. Learners must understand not only how to build a program, but also how to inspect build outputs, identify dependencies, and explain the work performed by the toolchain.

The module also introduces the distinction between hosted and freestanding C++ compilation. This investigation is limited to compiler and linking behaviour. It does not introduce kernel development or bootable system construction.

## 2. Learning Outcomes

By the end of this module, learners should be able to:

| ID | Learning outcome |
|---|---|
| LO1 | Explain the C++ build pipeline, including preprocessing, compilation, assembly, and linking. |
| LO2 | Build and maintain a multi-file C++23 project using Clang, GNU Make, and explicit dependency tracking. |
| LO3 | Configure, build, and inspect a C++23 project using CMake and Ninja. |
| LO4 | Configure, build, and inspect the same project using Meson and Ninja. |
| LO5 | Produce and inspect object files, static libraries, shared libraries, and ELF executables. |
| LO6 | Compare Debug and Release build configurations and verify their effective compiler and linker options. |
| LO7 | Explain the differences between hosted and freestanding compilation through bounded compiler and linking experiments. |
| LO8 | Reproduce the project builds from a fresh checkout and provide evidence that the documented build procedures work. |

## 3. Prerequisites

Learners must have completed the Wireframe Foundation Pathway.

Required preparation includes:

- Basic C++ programming and compilation.
- Familiarity with variables, functions, classes, and header files.
- Basic Linux terminal usage.
- Familiarity with directories, files, and command-line arguments.
- Basic Git operations, including cloning a repository and inspecting changes.
- Ability to edit source code and read compiler diagnostics.

Prior experience with GNU Make, CMake, Meson, or Ninja is not required.

The required development environment and tool versions are defined by [`LABORATORY.md`](../LABORATORY.md) and [`tooling/versions.env`](../tooling/versions.env).

## 4. Scope

### 4.1 Included

This module covers:

- The C++ compilation and linking pipeline.
- Compiler drivers and toolchain components.
- Translation units and header dependencies.
- Object files and executable generation.
- Handwritten GNU Make build rules.
- Incremental builds and dependency tracking.
- CMake project configuration.
- Meson project configuration.
- Ninja build execution.
- Static and shared libraries.
- ELF executable and object-file inspection.
- Debug and Release build configurations.
- Hosted and freestanding compilation.
- Build reproducibility and clean-checkout verification.

### 4.2 Excluded

The following subjects are outside this module:

- Compiler construction and compiler internals.
- Advanced linker implementation details.
- Advanced CMake or Meson metaprogramming.
- Cross-compilation and toolchain-file development.
- Kernel compilation and kernel development.
- Bootloaders and bootable images.
- Operating-system development.
- Advanced dynamic-loader internals.
- Debugger and sanitizer workflows.
- Performance profiling and benchmarking.
- Continuous integration and deployment infrastructure.

Freestanding compilation is an isolated investigation. It does not require a bootable program, custom boot linker script, kernel entry point, bootloader, virtual machine, or hardware execution.

## 5. Toolchain and Build-System Model

Wireframe uses a consistent toolchain model.

| Component | Role | Programme policy |
|---|---|---|
| Clang | C++ compiler | Primary compiler |
| GCC | C++ compiler | Compatibility compiler |
| GNU Binutils | Object-file and binary inspection tools | Supporting toolchain |
| GNU Make | Build automation | Handwritten Makefile exercises |
| CMake | Build-system generator | Primary project configuration |
| Meson | Build-system generator | Alternative project configuration |
| Ninja | Build executor | Primary generated-build executor |

The tools have distinct responsibilities:

- Clang and GCC compile C++ source code.
- CMake and Meson describe and configure project builds.
- Ninja executes generated build instructions.
- GNU Make executes handwritten Makefiles.
- GNU Binutils provides utilities for inspecting object files, symbols, and ELF binaries.

CMake and Meson are not compiler replacements. Ninja is not a project configuration language. GNU Make is not required to execute CMake or Meson projects in this module.

### 5.1 C++ Standard

All module projects must explicitly request C++23.

CMake projects must use:

```cmake
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
```

Meson projects must declare the language standard:

```meson
project(
  'wireframe-m01',
  'cpp',
  default_options : ['cpp_std=c++23']
)
```

Handwritten Makefiles must explicitly select the standard:

```makefile
CXXFLAGS += -std=c++23
```

A successful build does not independently prove that the requested language standard was applied. Learners must inspect the effective compiler invocation or generated build configuration.

### 5.2 Compiler Compatibility

Clang is the primary compiler throughout this module.

GCC is used to verify that the project does not depend unnecessarily on Clang-specific behaviour.

Both compilers must be tested against the same project sources. Differences in diagnostics, supported features, or generated outputs must be documented where relevant.

## 6. Technical Content

### 6.1 The C++ Build Pipeline

Learners study the stages involved in transforming C++ source code into an executable program.

The pipeline includes:

- Preprocessing.
- Compilation.
- Assembly.
- Linking.

Topics include:

- Header inclusion and macro expansion.
- Translation units.
- Compiler frontends and backends.
- Intermediate compilation output.
- Assembly generation.
- Relocatable object files.
- Symbol references and definitions.
- Static and dynamic linking.
- Executable generation.

Learners must distinguish between the compiler driver and the individual tools it invokes.

They must also understand that the exact internal sequence and intermediate files depend on the compiler and selected options.

### 6.2 Translation Units and Dependencies

Learners examine how multi-file C++ applications are organised and built.

Topics include:

- Source files and header files.
- Declarations and definitions.
- Header guards and `#pragma once`.
- Include dependencies.
- Separate compilation.
- Object-file generation.
- Linking multiple object files.
- Undefined and duplicate symbol errors.
- Dependency tracking and incremental rebuilds.

Practical exercises must demonstrate why changes to a header can require rebuilding multiple translation units.

### 6.3 GNU Make

Learners create and maintain a handwritten Makefile.

Topics include:

- Targets.
- Prerequisites.
- Recipes.
- Variables.
- Automatic variables.
- Pattern rules.
- Phony targets.
- Compiler and linker flags.
- Object-file organisation.
- Generated dependency files.
- Incremental builds.
- Clean targets.

The project must generate header dependencies using compiler-supported dependency generation.

The Makefile must use:

```makefile
-MMD -MP
```

Learners must understand the purpose of these options and how generated dependency files are included in subsequent builds.

The practical work must distinguish between a no-op build, a source-triggered rebuild, and a header-triggered rebuild.

### 6.4 CMake and Ninja

Learners configure the project using CMake and build it using Ninja.

Topics include:

- `CMakeLists.txt`.
- Project declaration.
- Minimum CMake version.
- Compiler selection.
- C++ standard configuration.
- Executable targets.
- Library targets.
- Include directories.
- Target dependencies.
- Build directories.
- Generator selection.
- Debug and Release configurations.
- Build and clean operations.

Learners must understand the difference between CMake configuration and Ninja build execution.

They must also inspect generated build information to establish which compiler and flags are being used.

### 6.5 Meson and Ninja

Learners configure the same project using Meson and execute its build using Ninja.

Topics include:

- `meson.build`.
- Project declarations.
- Language standard configuration.
- Executable targets.
- Static and shared library targets.
- Include directories.
- Dependencies.
- Build directories.
- Build types.
- Configuration inspection.
- Build and clean operations.

Learners compare the Meson workflow with the CMake workflow.

The comparison must focus on project configuration, target declarations, dependency management, and build execution rather than treating either system as a replacement for the compiler.

### 6.6 Libraries and ELF Inspection

Learners examine the relationship between source files, object files, libraries, and executable binaries.

Topics include:

- Relocatable object files.
- Static libraries.
- Shared libraries.
- Symbol tables.
- Undefined and defined symbols.
- Relocations.
- ELF headers.
- ELF sections.
- ELF program headers.
- Dynamic dependencies.
- Executable file identification.

Relevant inspection tools include:

- `file`
- `ar`
- `nm`
- `readelf`

Learners must identify the differences between object files, static libraries, shared libraries, and executable files.

They must also explain what the selected inspection commands reveal and what they do not establish.

### 6.7 Debug and Release Configurations

Learners compare Debug and Release builds.

Topics include:

- Debug information.
- Optimisation levels.
- Compiler flags.
- Linker flags.
- Build configuration selection.
- Generated build settings.
- Differences in resulting binaries.

Learners must inspect the effective build configuration rather than relying only on the configuration name.

They must explain why Debug and Release builds can produce different outputs from the same source code.

### 6.8 Hosted and Freestanding Compilation

Learners investigate the distinction between hosted and freestanding C++ implementations.

Topics include:

- Hosted implementation requirements.
- Freestanding implementation requirements.
- Standard library availability.
- Runtime and startup dependencies.
- Compiler options affecting standard-library and runtime linking.
- Object-file generation.
- Linking requirements.
- Compiler-generated runtime operations.

The investigation must distinguish successful compilation from successful linking and execution.

Learners must record:

- The compiler command used.
- The selected compilation options.
- The resulting diagnostics.
- The generated files.
- The linking outcome.
- The observed runtime dependencies, where applicable.

A failed link does not necessarily indicate that compilation failed. Similarly, a warning does not necessarily produce a non-zero exit status.

Learners must record the actual exit status and diagnostics rather than assuming a particular outcome.

Incomplete or unsuccessfully linked outputs must not be executed.

This investigation does not require a custom operating-system runtime, kernel entry point, bootloader, bootable ELF image, or machine boot process.

## 7. Practical Work

All practical exercises use one progressively developed multi-file C++23 application.

The project must contain:

- An application entry point.
- At least one public header.
- At least one implementation source file.
- A separate application source file.
- A reusable operations component that can be built as a library.

The project must remain small enough to support focused investigation of build behaviour without introducing unrelated application complexity.

### P01 — Compilation Pipeline

Objective: Understand how C++ source code becomes an executable program.

Tasks:

- Create the initial multi-file project.
- Compile the project using Clang.
- Inspect preprocessing output.
- Generate assembly output.
- Generate relocatable object files.
- Link the object files into an executable.
- Repeat the essential compilation using GCC.
- Record the commands and outputs.

Acceptance criteria:

- The project compiles using Clang.
- The project compiles using GCC.
- The learner identifies the compilation stages.
- The learner can distinguish source files, object files, and executable outputs.
- The learner explains the role of the compiler driver and linker.

### P02 — GNU Make

Objective: Build the project using a handwritten Makefile.

Tasks:

- Create a Makefile for the multi-file project.
- Define compiler and linker variables.
- Define object-file generation rules.
- Define the executable target.
- Add generated dependency tracking.
- Add a clean target.
- Verify incremental build behaviour.
- Repeat the build with GCC.

Acceptance criteria:

- A clean build produces the executable.
- A second build without source changes performs no unnecessary compilation.
- Changing one implementation source rebuilds its affected object and the executable.
- Changing a shared header rebuilds all dependent objects and the executable.
- Unrelated objects are not rebuilt.
- The clean target removes generated build outputs.
- A subsequent build recreates the required outputs.
- The learner explains the dependency relationships.

### P03 — CMake and Ninja

Objective: Configure and build the project using CMake and Ninja.

Tasks:

- Create a `CMakeLists.txt`.
- Declare the project and C++23 standard.
- Define the executable target.
- Define the reusable library target.
- Configure a Ninja build directory.
- Build the project.
- Inspect the generated build configuration.
- Repeat the build using GCC.

Acceptance criteria:

- CMake configures the project successfully.
- Ninja builds the configured targets.
- The requested C++23 standard is applied.
- The learner identifies the compiler selected by CMake.
- The learner explains the distinction between configuration and build execution.
- The resulting executable runs successfully.
- The project also builds with GCC when configured to use it.

### P04 — Meson and Ninja

Objective: Configure and build the same project using Meson and Ninja.

Tasks:

- Create a `meson.build` file.
- Declare the project and C++23 standard.
- Define the executable target.
- Define the reusable library target.
- Configure the build directory.
- Build the project using Ninja.
- Inspect the generated build configuration.
- Compare the workflow with CMake.

Acceptance criteria:

- Meson configures the project successfully.
- Ninja builds the configured targets.
- The requested C++23 standard is applied.
- The learner identifies the compiler selected by Meson.
- The learner explains the distinction between Meson configuration and Ninja execution.
- The resulting executable runs successfully.
- The learner documents meaningful differences between the CMake and Meson workflows.

### P05 — Libraries and ELF Inspection

Objective: Understand library generation and inspect Linux binary outputs.

Tasks:

- Build the reusable component as a static library.
- Link the application against the static library.
- Build the reusable component as a shared library.
- Link the application against the shared library.
- Identify the generated files using `file`.
- Inspect the static library using `ar`.
- Inspect symbols using `nm`.
- Inspect ELF headers and sections using `readelf`.
- Inspect dynamic dependencies where applicable.
- Run both application variants and compare their behaviour.

Acceptance criteria:

- The static library is generated successfully.
- The shared library is generated successfully.
- The static application links and runs.
- The shared application links and runs in the configured environment.
- The learner identifies the relevant ELF file types.
- The learner can locate and explain relevant symbols.
- The learner can explain the differences between static and shared linking.
- The learner records the inspection commands and relevant outputs.

### P06 — Build Configurations and Freestanding Investigation

Objective: Compare build configurations and investigate hosted and freestanding compilation.

Tasks:

- Configure a Debug build.
- Configure a Release build.
- Inspect the effective compiler and linker options.
- Compare generated binaries.
- Perform a bounded freestanding compilation experiment.
- Investigate the resulting object files and linking requirements.
- Record compiler diagnostics and exit statuses.
- Explain the observed differences between hosted and freestanding compilation.

Acceptance criteria:

- Debug and Release builds complete successfully.
- The learner identifies relevant differences in compiler and linker options.
- The learner explains the purpose of Debug and Release configurations.
- The freestanding experiment records its exact compiler options.
- The learner distinguishes compilation success from linking success.
- The learner documents observed runtime and startup dependencies.
- No incomplete output is executed.
- The investigation does not introduce a kernel, bootloader, or bootable image requirement.

## 8. Deliverables

Learners must submit a repository containing:

| Deliverable | Required evidence |
|---|---|
| Project source | Complete multi-file C++23 application |
| GNU Make workflow | Handwritten Makefile and generated dependency handling |
| CMake workflow | CMake project configuration |
| Meson workflow | Meson project configuration |
| Static library | Successfully generated static library |
| Shared library | Successfully generated shared library |
| Debug build | Build configuration and verification evidence |
| Release build | Build configuration and verification evidence |
| ELF inspection | Recorded inspection commands and relevant outputs |
| Freestanding investigation | Compiler commands, diagnostics, and findings |
| Build documentation | Instructions for configuring and building the project |
| Evidence record | Results mapped to learning outcomes and acceptance criteria |

Generated build directories and binary outputs should not be committed unless the laboratory instructions explicitly require them.

The repository must contain sufficient instructions for another person to reproduce the documented builds from a fresh checkout.

## 9. Evidence Requirements

Evidence must demonstrate the learner's understanding and the actual behaviour of the project.

The evidence record must include:

- Operating-system and architecture information.
- Clang and GCC versions.
- Compilation commands and selected options.
- Preprocessing, assembly, and object-file observations.
- GNU Make build results.
- No-op build results.
- Source and header dependency rebuild results.
- CMake configuration and Ninja build results.
- Meson configuration and Ninja build results.
- Static and shared library generation.
- ELF inspection results.
- Debug and Release configuration comparisons.
- Freestanding compilation and linking observations.
- Fresh-checkout reproduction results.

Evidence should use command output, source files, build configuration, and recorded observations where possible.

Screenshots may supplement evidence but are not sufficient when more direct and reproducible evidence is available.

The learner must explain what each piece of evidence establishes. Copying terminal output without interpretation does not demonstrate competency.

## 10. Learning Outcome and Evidence Mapping

| Learning outcome | Practical work | Programme outcomes |
|---|---|---|
| LO1 — Explain the C++ build pipeline | P01, P02 | PO1, PO7 |
| LO2 — Build using GNU Make | P02, P05 | PO1, PO7 |
| LO3 — Build using CMake and Ninja | P03 | PO1, PO7 |
| LO4 — Build using Meson and Ninja | P04 | PO1, PO7 |
| LO5 — Generate and inspect libraries and ELF outputs | P05 | PO1, PO7 |
| LO6 — Compare Debug and Release configurations | P06 | PO1, PO7 |
| LO7 — Investigate hosted and freestanding compilation | P06 | PO1, PO7 |
| LO8 — Reproduce builds from a fresh checkout | P02–P06 | PO1, PO7 |

### Programme Outcome References

The programme outcome identifiers refer to `COURSE.md`.

- PO1: Design and implement Linux software using modern C++.
- PO7: Test, harden, measure, and document production-oriented software.

M01 establishes foundational build-system and binary-inspection practices. It does not assess advanced debugging, profiling, observability, or production hardening.

## 11. Workload Estimate

| Activity | Estimated hours |
|---|---|
| P01 — Compilation pipeline | 4 |
| P02 — GNU Make | 6 |
| P03 — CMake and Ninja | 9 |
| P04 — Meson and Ninja | 5 |
| P05 — Libraries and ELF inspection | 16 |
| P06 — Build configurations and freestanding investigation | 5 |
| Total | 45 |

The workload is a planning estimate, not a validated completion time.

Actual learner time must be recorded during the laboratory pilot. The estimate should be reviewed if practical work, assessment evidence, or toolchain behaviour requires more time.

## 12. Exit Criteria

A learner may complete M01 only when all the following criteria are satisfied:

- Explain the C++ preprocessing, compilation, assembly, and linking stages.
- Build the multi-file project using Clang.
- Build the project using GCC.
- Generate and inspect intermediate compilation outputs.
- Build the project using a handwritten GNU Makefile.
- Demonstrate correct source and header dependency tracking.
- Demonstrate a no-op build and a clean rebuild.
- Configure and build the project using CMake and Ninja.
- Configure and build the project using Meson and Ninja.
- Generate and inspect static and shared libraries.
- Explain relevant ELF structures and symbols.
- Compare Debug and Release configurations using actual build evidence.
- Explain the observed differences between hosted and freestanding compilation.
- Reproduce the documented build workflows from a fresh checkout.
- Submit the required deliverables and evidence record.
- Explain the technical decisions and results without relying solely on copied commands or output.

A successful build, a tool-version check, or a completed exercise alone does not establish module completion.

All applicable learning outcomes and acceptance criteria must be supported by evidence.

## 13. References

### 13.1 Clang

- [Clang Documentation](https://clang.llvm.org/docs/)
- [Clang Command Line Argument Reference](https://clang.llvm.org/docs/ClangCommandLineReference.html)
- [Clang Users Manual](https://clang.llvm.org/docs/UsersManual.html)

### 13.2 GCC

- [GCC Documentation](https://gcc.gnu.org/onlinedocs/)
- [GCC Preprocessor Options](https://gcc.gnu.org/onlinedocs/gcc/Preprocessor-Options.html)

### 13.3 C++

- [ISO C++](https://isocpp.org/)
- [C++ Standards](https://isocpp.org/std/the-standard)

### 13.4 GNU Make

- [GNU Make Manual](https://www.gnu.org/software/make/manual/)
- [Automatic Prerequisites](https://www.gnu.org/software/make/manual/html_node/Automatic-Prerequisites.html)

### 13.5 CMake

- [CMake Documentation](https://cmake.org/documentation/)
- [CXX_STANDARD](https://cmake.org/cmake/help/latest/prop_tgt/CXX_STANDARD.html)
- [Ninja Generator](https://cmake.org/cmake/help/latest/generator/Ninja.html)
- [CMake Build Configurations](https://cmake.org/cmake/help/latest/manual/cmake-buildsystem.7.html#build-configurations)

### 13.6 Meson

- [Meson Documentation](https://mesonbuild.com/)
- [Meson Project Function](https://mesonbuild.com/Reference-manual_functions_project.html)
- [Meson Built-in Options](https://mesonbuild.com/Builtin-options.html)

### 13.7 Ninja

- [Ninja Manual](https://ninja-build.org/manual.html)

### 13.8 GNU Binutils and ELF

- [GNU Binutils Documentation](https://sourceware.org/binutils/docs/)
- [GNU ar](https://sourceware.org/binutils/docs/binutils/ar.html)
- [GNU nm](https://sourceware.org/binutils/docs/binutils/nm.html)
- [GNU readelf](https://sourceware.org/binutils/docs/binutils/readelf.html)
- [System V ABI — ELF](https://refspecs.linuxfoundation.org/elf/gabi4+/contents.html)

### 13.9 Wireframe Laboratory

- Laboratory Specification
- Tool Version Manifest
- Programme Specification

## 14. Review and Approval

Status: Proposed

This specification must be reviewed against the actual laboratory environment before approval.

The review must establish:

- Practical instructions work with the pinned toolchain.
- Clang and GCC both support the required C++23 workflows.
- GNU Make dependency tracking behaves as specified.
- CMake and Meson generate the expected Ninja builds.
- Static and shared library exercises work in the target environment.
- ELF inspection instructions produce interpretable evidence.
- Hosted and freestanding experiments remain within the module scope.
- The estimated workload is realistic.

M01 must not be marked approved until its practical exercises, technical requirements, workload, and exit criteria have been validated.
