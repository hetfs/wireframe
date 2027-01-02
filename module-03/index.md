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
```

When debugging an ASan-instrumented executable, disable leak detection for that debugger session:

```bash
ASAN_OPTIONS=detect_leaks=0
```

Leak checks must be performed in a separate execution, outside the debugger.

### 5.5 UndefinedBehaviorSanitizer

- UndefinedBehaviorSanitizer instrumentation.
- Signed integer overflow.
- Invalid operations covered by supported UBSan checks.
- Interpreting runtime diagnostics.
- Correcting undefined behaviour.
- Understanding the limits of sanitizer coverage.

### 5.6 LeakSanitizer

- LeakSanitizer detection and reporting.
- Integration with AddressSanitizer on supported Linux configurations.
- Identifying allocation sites associated with leaks.
- Correcting resource-management defects.
- Running leak checks independently of debugger sessions.

Example:

```bash
ASAN_OPTIONS=detect_leaks=1 ./build/asan/application
```

LeakSanitizer does not provide the same leak classifications as Valgrind Memcheck. In particular, the `still reachable` classification belongs to Memcheck reporting.

### 5.7 Valgrind Memcheck

- Running programs under Memcheck.
- Invalid reads and writes.
- Use of uninitialised values.
- Invalid frees and allocation/deallocation mismatches.
- Leak classifications, including definitely lost, indirectly lost, possibly lost and still reachable.
- Allocation tracking and origin information.
- Interpreting and comparing diagnostic reports.

Memcheck must run against a separate executable that is not AddressSanitizer-instrumented.

### 5.8 Diagnostic Evidence and Verification

- Reproducing a defect from documented instructions.
- Recording compiler and tool versions.
- Capturing relevant diagnostic output.
- Identifying the source location and underlying cause.
- Applying a justified correction.
- Rebuilding and rerunning the relevant checks.
- Verifying regression behaviour.
- Explaining tool limitations and unresolved findings.

A clean sanitizer or Memcheck run does not prove that a program is free of all defects.

## 6. Practical Work

The module contains six practicals with a combined workload of 60 hours.

| Practical | Focus | Hours | Deliverable |
| --- | --- | ---: | --- |
| P01 | Debugger Fundamentals | 10 | D01 |
| P02 | Execution State and Optimized Builds | 8 | D02 |
| P03 | AddressSanitizer Investigation | 14 | D03 |
| P04 | Undefined Behaviour and Leak Detection | 10 | D04 |
| P05 | Valgrind and Comparative Diagnosis | 10 | D05 |
| P06 | Integrated Debugging Report | 8 | D06 |
| **Total** | | **60** | |

### P01: Debugger Fundamentals

**Workload:** 10 hours

Learners investigate a controlled logic or state-related defect using LLDB or GDB.

Required activities:

- Build the supplied C++23 program with debug information.
- Set and manage breakpoints.
- Step through function execution.
- Inspect variables and expressions.
- Navigate stack frames and call stacks.
- Use a conditional breakpoint or watchpoint.
- Identify the execution path responsible for the defect.
- Correct the defect and verify the result.
- Record the diagnosis and supporting debugger evidence.

**Deliverable:** D01.

### P02: Execution State and Optimized Builds

**Workload:** 8 hours

Learners compare Debug and optimized builds with retained debug information.

Required activities:

- Configure a Debug build.
- Configure a separate `RelWithDebInfo` build.
- Compare source-level stepping and variable visibility.
- Investigate the effects of optimization and inlining.
- Explain differences in debugger output.
- Perform a short core-file inspection where the host environment permits. If core generation is unavailable, use an instructor-provided core file.

`RelWithDebInfo` normally defines `NDEBUG`, which disables standard `assert` checks. Learners must account for this when comparing builds. An assertion disappearing is not evidence of an optimization effect. Use explicit diagnostic output or a separate test configuration when comparing program behaviour.

Debug build:

```bash
cmake -S . -B build/debug -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=Debug

cmake --build build/debug
```

Optimized build with debug information:

```bash
cmake -S . -B build/relwithdebinfo -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo

cmake --build build/relwithdebinfo
```

**Deliverable:** D02.

### P03: AddressSanitizer Investigation

**Workload:** 14 hours

Learners investigate memory-access and lifetime defects using AddressSanitizer.

Required activities:

- Configure an ASan-instrumented build.
- Investigate a heap buffer overflow.
- Investigate a use-after-free defect.
- Investigate a stack or lifetime-related defect, including use-after-scope or use-after-return.
- Interpret diagnostic locations and allocation/deallocation histories.
- Correct the defects.
- Rebuild and verify the corrections.
- Repeat applicable checks with GCC where supported.

Example configuration:

```bash
cmake -S . -B build/asan -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_CXX_FLAGS="-g -O1 -fno-omit-frame-pointer -fsanitize=address -fsanitize-address-use-after-scope"

cmake --build build/asan
```

Use-after-return detection:

```bash
ASAN_OPTIONS=detect_stack_use_after_return=1 \
  ./build/asan/application
```

Leak detection must be disabled during debugger sessions and performed separately as described in Section 5.6.

**Deliverable:** D03.

### P04: Undefined Behaviour and Leak Detection

**Workload:** 10 hours

Learners investigate undefined behaviour and resource leaks.

Required activities:

- Configure a UBSan-instrumented build.
- Reproduce signed integer overflow.
- Investigate another supported undefined-behaviour check.
- Interpret UBSan diagnostics.
- Correct the identified defects.
- Create a controlled resource leak.
- Detect the leak using LeakSanitizer in a separate execution.
- Verify the corrections.

Example UBSan configuration:

```bash
cmake -S . -B build/ubsan -G Ninja \
  -DCMAKE_CXX_COMPILER=clang++ \
  -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_CXX_FLAGS="-g -O1 -fno-sanitize-recover=all -fsanitize=undefined"

cmake --build build/ubsan
```

Example leak check:

```bash
ASAN_OPTIONS=detect_leaks=1 \
  ./build/asan/application
```

**Deliverable:** D04.

### P05: Valgrind and Comparative Diagnosis

**Workload:** 10 hours

Learners use Valgrind Memcheck to investigate memory errors and compare its results with sanitizer diagnostics.

Required activities:

- Build a separate executable without AddressSanitizer instrumentation.
- Run the executable under Memcheck.
- Investigate an invalid memory access.
- Investigate an uninitialised-value use.
- Investigate a controlled resource leak.
- Interpret leak classifications, including still reachable.
- Use allocation-origin information to support diagnosis.
- Compare relevant findings with ASan and LSan.
- Correct the defects and verify the results.

Example:

```bash
valgrind \
  --tool=memcheck \
  --leak-check=full \
  --show-leak-kinds=all \
  --track-origins=yes \
  --error-exitcode=1 \
  ./build/debug/application
```

**Deliverable:** D05.

### P06: Integrated Debugging Report

**Workload:** 8 hours

Learners consolidate their investigation evidence from P01–P05 into a reproducible technical report.

Required activities:

- Select and document representative defects investigated during the module.
- Record the commands and build configurations used.
- Include relevant debugger and diagnostic output.
- Explain the cause of each selected defect.
- Document the corrections and verification results.
- Compare the capabilities and limitations of the tools.
- Identify any unresolved findings or checks that could not be completed.
- Provide conclusions supported by the recorded evidence.

**Deliverable:** D06.

## 7. Deliverables and Evidence

| Deliverable | Required evidence |
| --- | --- |
| D01: Debugger Investigation | Build commands, debugger session evidence, execution trace, identified defect, correction and verification. |
| D02: Build and Execution Analysis | Debug and `RelWithDebInfo` configurations, comparison evidence, optimization analysis and core-file exercise evidence or documented environment limitation. |
| D03: AddressSanitizer Report | Build configuration, diagnostic output, defect analysis, corrections and verification results. |
| D04: UBSan and Leak Report | UBSan configuration and diagnostics, leak-detection evidence, defect analysis, corrections and verification results. |
| D05: Memcheck Report | Non-ASan build evidence, Memcheck output, memory-error and leak analysis, tool comparison and verification results. |
| D06: Integrated Debugging Report | Reproducible investigation instructions, selected diagnostic evidence, root-cause analysis, corrections, regression checks and tool limitations. |

D06 is produced in P06 from D01–D05 evidence. It adds no separate practical or workload.

### 7.1 Learning Outcome Traceability

| Learning outcomes | Practical | Deliverable |
| --- | --- | --- |
| LO1–LO3 | P01 | D01 |
| LO4 | P02 | D02 |
| LO5, LO9 | P03 | D03 |
| LO6, LO7, LO9 | P04 | D04 |
| LO7, LO8 | P05 | D05 |
| LO8, LO10 | P06 | D06 |

### 7.2 Assessment Requirements

The learner must demonstrate that:

- [ ] All six practicals are completed and their corresponding deliverables are submitted.
- [ ] Each learning outcome is supported by the mapped practical and deliverable evidence.
- [ ] At least one supplied defect not previously seen is diagnosed.
- [ ] The learner can explain and repeat that diagnosis independently.
- [ ] Diagnoses identify the underlying cause rather than merely reproduce tool output.
- [ ] Corrections are supported by successful rebuild and relevant verification evidence.
- [ ] Debugger, sanitizer and Memcheck findings are interpreted accurately.
- [ ] Tool limitations and unresolved findings are documented.
- [ ] Commands, configurations and evidence are sufficiently detailed to reproduce the investigations.
- [ ] No failed or skipped check is recorded as passed.

A diagnostic message alone is not sufficient evidence of understanding. Learners must explain the defect, its cause and the reasoning behind the correction.

## 8. Exit Criteria

M03 is complete only when every requirement in Section 7.2 is satisfied and all ten learning outcomes are demonstrated. D01–D06 must be submitted and accepted.

A learner who cannot satisfy these requirements must address the identified gaps before progression.

### 8.1 Pilot Validation

The initial pilot must evaluate:

- Whether the 60-hour workload is achievable without reducing assessment depth.
- Whether the prerequisites adequately prepare learners.
- LLDB or GDB compatibility with the laboratory environment.
- Clang and applicable GCC compatibility.
- AddressSanitizer, UndefinedBehaviorSanitizer and LeakSanitizer behaviour.
- Valgrind Memcheck compatibility and diagnostic reliability.
- The availability of core-file exercises.
- The clarity and reproducibility of practical instructions.
- The consistency and sufficiency of assessment evidence.

Pilot outcomes:

- **Pass:** The specification meets the pilot acceptance requirements.
- **Pass with observations:** The specification is usable, with documented improvements required.
- **Revision required:** Material technical, workload or assessment problems prevent acceptance.

A successful pilot supports consideration for programme approval. It does not automatically change the module's Proposed status.

## 9. References

- [Clang AddressSanitizer](https://clang.llvm.org/docs/AddressSanitizer.html)
- [Clang UndefinedBehaviorSanitizer](https://clang.llvm.org/docs/UndefinedBehaviorSanitizer.html)
- [Clang LeakSanitizer](https://clang.llvm.org/docs/LeakSanitizer.html)
- [GCC Instrumentation Options](https://gcc.gnu.org/onlinedocs/gcc/Instrumentation-Options.html)
- [GDB Documentation](https://sourceware.org/gdb/current/onlinedocs/gdb/)
- [LLDB Tutorial](https://lldb.llvm.org/use/tutorial.html)
- [Valgrind User Manual](https://valgrind.org/docs/manual/manual.html)
