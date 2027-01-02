# M03: Debugging and Sanitizers

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 4 weeks (pending pilot) |
| Workload | 60 hours total learner effort, 15 hours per week (estimate) |
| Platform | Linux x86-64 |
| Language | C++23 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Debugger | LLDB or GDB |
| Prerequisites | Foundation Pathway, M01 and M02 |
| Next module | M04 |

## 1. Purpose

Develop the practical skills required to investigate, reproduce, diagnose and correct defects in C++ programs.

Learners use source-level debuggers, compiler diagnostic builds, runtime sanitizers and memory-analysis tools to identify defects and establish their causes. They must support each diagnosis with reproducible commands, diagnostic output and evidence that the correction resolves the problem.

The module builds on the compilation and build-system knowledge from M01 and the object lifetime and ownership concepts from M02. It does not repeat those subjects as standalone learning objectives.

## 2. Learning Outcomes

By the end of this module, learners will be able to:

- **LO1:** Configure C++23 diagnostic builds with appropriate debug information and compiler settings.
- **LO2:** Use LLDB or GDB to set breakpoints, control execution and inspect program state.
- **LO3:** Trace function calls, inspect stack frames and identify execution paths associated with defects.
- **LO4:** Explain how compiler optimization affects source-level debugging, variable visibility and diagnostic evidence.
- **LO5:** Configure and interpret AddressSanitizer diagnostics for invalid memory access and lifetime violations.
- **LO6:** Configure and interpret UndefinedBehaviorSanitizer diagnostics.
- **LO7:** Detect resource leaks and memory errors using LeakSanitizer and Valgrind Memcheck.
- **LO8:** Explain the capabilities and limitations of debuggers, sanitizers and memory-analysis tools.
- **LO9:** Correct diagnosed defects and verify that the corrections do not introduce regressions.
- **LO10:** Produce reproducible diagnostic evidence and a technically supported investigation report.

## 3. Prerequisites

Learners must have completed:

- Foundation Pathway.
- M01: Toolchain and Build Pipeline.
- M02: Memory and Ownership in C++.

Learners must be able to:

- Build and run C++23 programs using CMake and Ninja.
- Use compiler and linker options.
- Explain object lifetime, storage duration and ownership.
- Understand pointers, references, RAII and standard smart pointers.
- Read compiler diagnostics and use basic command-line tools.

M03 assumes these capabilities and focuses on investigating defects rather than reteaching their underlying programming concepts.

## 4. Scope

### 4.1 Included

- Debug and diagnostic build configurations.
- Debug information and source-level debugging.
- LLDB or GDB fundamentals.
- Breakpoints, conditional breakpoints and watchpoints.
- Stack frames, call stacks and variable inspection.
- Optimized builds with debug information.
- Basic core-file inspection where the environment permits.
- AddressSanitizer (ASan).
- UndefinedBehaviorSanitizer (UBSan).
- LeakSanitizer (LSan).
- Valgrind Memcheck.
- Reproduction, diagnosis, correction and regression verification.
- Diagnostic evidence and investigation reports.

### 4.2 Excluded

- Object lifetime and ownership fundamentals already covered in M02.
- Kernel debugging and kernel development.
- ThreadSanitizer and concurrency-race investigation, covered in M07.
- Profiling and performance benchmarking.
- Fuzzing, covered in M15.
- Production observability and distributed tracing.
- Advanced core-dump analysis and process-control techniques.
- MemorySanitizer (MSan), which is outside this module's required toolchain.

Memcheck provides the required exercise for detecting uses of uninitialised values.

## 5. Technical Content

### 5.1 Diagnostic Build Configurations

- Debug information and compiler diagnostic options.
- Debug and optimized build configurations.
- Compiler and linker instrumentation.
- Reproducible build and execution commands.
- Differences between source-level and machine-level execution.

Learners must distinguish between a Debug build and an optimized build that retains debug information.

### 5.2 Source-Level Debugging

- LLDB or GDB interface and execution model.
- Breakpoints and conditional breakpoints.
- Stepping into, over and out of functions.
- Variable and expression inspection.
- Call stacks and stack-frame navigation.
- Watchpoints where supported.
- Reproducing defects and tracing execution paths.
- Basic inspection of a core file where supported.

### 5.3 Optimized Program Debugging

- Optimization and its effects on generated instructions.
- Variable visibility and optimized-out values.
- Inlining and source-level stepping.
- Debugging with `RelWithDebInfo`.
- Limits of debugger output when optimization changes program structure.

### 5.4 AddressSanitizer

- AddressSanitizer instrumentation and runtime.
- Heap buffer overflows.
- Stack buffer overflows.
- Use-after-free.
- Use-after-scope.
- Use-after-return.
- Interpreting source locations and allocation/deallocation histories.
- Correcting memory-access and lifetime defects.

Use-after-scope and use-after-return exercises reinforce the object lifetime concepts introduced in M02.

For use-after-return detection, use:

```bash
ASAN_OPTIONS=detect_stack_use_after_return=1
