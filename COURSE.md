# Wireframe

A 17-module Linux systems development programme from HETFS, covering C++, Linux internals, Rust and Zig.

[Programme Overview](#programme-overview) · [Scope](#scope) · [Programme Outcomes](#programme-outcomes) · [Curriculum Rules](#curriculum-rules) · [Prerequisites](#prerequisites) · [Environment](#environment) · [Curriculum Dashboard](#curriculum-dashboard) · [Stage Gates](#stage-gates) · [Programme Status](#programme-status) · [Change Log](#change-log)

## Programme Overview

Wireframe develops the knowledge and practical capabilities required to design, implement, debug, profile and harden Linux systems software.

The programme progresses from modern C++ and development tooling through operating-system interfaces, concurrency, networking, systems languages and production-oriented software engineering.

The core programme consists of 17 modules across five stages, followed by a capstone project.

| Component | Planning baseline | Workload |
|---|---:|---:|
| [Foundation Pathway](module-00/index.md) | 6 weeks | 10 hours per week (60 hours) |
| Core programme | 72 weeks | 10–15 hours per week |
| Combined | 78 weeks | |

These durations are planning estimates, not deadlines or completion limits. Learners may complete the programme earlier or require additional time.

## Scope

Wireframe focuses on Linux systems engineering, including:

- Modern C++ application and systems development.
- Linux and POSIX interfaces.
- Memory management, concurrency and resource lifecycles.
- Networked and event-driven software.
- Debugging, profiling and observability.
- Rust and Zig for appropriate systems programming tasks.
- Testing, hardening and performance engineering.

The programme is not a general Linux administration, distribution development or operating-system kernel development course.

Kernel development, including building and booting a kernel, belongs in a separate C programming and kernel-development pathway.

The following areas are outside the core programme:

- Distribution administration.
- Container orchestration.
- High-performance computing.
- GPU programming.
- Python.
- Certification preparation.
- Operating-system kernel development.

## Programme Outcomes

By completing Wireframe, learners should be able to:

1. Design and implement Linux software using modern C++.
2. Understand and apply operating-system and POSIX interfaces.
3. Manage memory, concurrency and resource lifecycles.
4. Build networked and event-driven software.
5. Use debugging, profiling and observability to investigate system behaviour.
6. Apply Rust and Zig to appropriate systems programming tasks.
7. Test, harden, measure and document production-oriented software.

These outcomes describe the technical capabilities developed through the programme. They do not introduce additional assessment requirements.

Module specifications and their exit criteria define the requirements for module completion. The applicable assessment documentation governs assessment.

## Curriculum Rules

- A module is **Done** only when every required deliverable and exit criterion has been verified.
- Complete the applicable stage gate before progressing to the next stage.
- Record waivers, module substitutions and scope changes in the change log.
- Track module status, dates and hours only in the curriculum dashboard.
- C++ is the primary language unless a module explicitly requires Rust or Zig.
- Learners are not required to write C. Linux and POSIX interfaces are accessed through C++.
- Use stable tool releases pinned to exact versions. Do not use nightly, preview or release-candidate builds, or unstable features.
- Retest affected exercises before adopting newer tool releases.
- Record release incompatibilities and their impact. Do not silently downgrade.
- Do not weaken assessment requirements to meet time estimates.
- Record skipped and unsupported tests with reasons. A skipped test is not a pass.

## Prerequisites

Entry into the core programme requires:

- Completion of all three Foundation Pathway projects.
- A **Competent** decision for all 28 foundation competencies.

The [Foundation Pathway](module-00/index.md) defines the required competencies and progression criteria.

Advanced templates, in-depth move semantics, custom allocators, concurrency and system-call programming are not entry requirements.

## Environment

The [laboratory specification](LABORATORY.md) defines the development tools, versions, execution environments, permissions and validation requirements.

| Decision | Choice |
|---|---|
| Platform | Linux, x86-64 primary |
| C++ | C++23 |
| Compilers | Clang primary, GCC compatibility checks |
| Rust and Zig | Stable releases, exact versions |
| Privileges | Least required; document, approve and restore changes |

## Curriculum Dashboard

Status: ☐ Not started · ◐ In progress · ⛔ Blocked · ☑ Done

| ID | Module | Stage | Weeks | Needs | Status | Started | Done | Hours |
|---|---|---:|---:|---|---|---|---|---:|
| M01 | Toolchain and build pipeline | 1 | 3 | — | ☐ | | | |
| M02 | Memory and ownership in C++ | 1 | 5 | M01 | ☐ | | | |
| M03 | Debugging and sanitizers | 1 | 4 | M01, M02 | ☐ | | | |
| M04 | Files, FDs and syscalls | 2 | 4 | Stage 1 gate | ☐ | | | |
| M05 | Processes, signals, job control | 2 | 4 | M04 | ☐ | | | |
| M06 | Virtual memory and page faults | 2 | 4 | M04 | ☐ | | | |
| M07 | Threads and atomics | 2 | 4 | M03, M05 | ☐ | | | |
| M08 | Sockets and TCP | 3 | 4 | Stage 2 gate | ☐ | | | |
| M09 | Event loops with epoll | 3 | 4 | M08 | ☐ | | | |
| M10 | io_uring | 3 | 4 | M09 | ☐ | | | |
| M11 | Observability | 3 | 3 | M09 | ☐ | | | |
| M12 | Rust ownership and `no_std` | 4 | 7 | Stage 3 gate | ☐ | | | |
| M13 | Rust async and FFI | 4 | 4 | M12 | ☐ | | | |
| M14 | Zig | 4 | 4 | M08 | ☐ | | | |
| M15 | Hardening and fuzzing | 4 | 3 | M03, M08 | ☐ | | | |
| M16 | Build the kv-server | 5 | 5 | M08, M09 | ☐ | | | |
| M17 | Attack, optimize, document | 5 | 6 | M11, M15, M16 | ☐ | | | |
| | **Total** | | **72** | | | | | |

### Stage Summary

| Stage | Modules | Weeks |
|---|---|---:|
| 1: Meet the machine | M01–M03 | 12 |
| 2: Talk to the kernel | M04–M07 | 16 |
| 3: Scale without dying | M08–M11 | 15 |
| 4: Rust, Zig and safety | M12–M15 | 18 |
| 5: Capstone | M16–M17 | 11 |

## Stage Gates

A stage gate determines whether a learner can progress to the next stage.

A stage gate passes only when:

1. All required modules in the stage are complete.
2. Required deliverables and module exit criteria have been verified.
3. Required assessment evidence is available.
4. Outstanding issues and approved waivers are documented.
5. A progression decision has been recorded.

The decision must be one of:

- **Proceed:** All progression requirements are satisfied.
- **Repeat:** One or more requirements remain incomplete or unverified.
- **Waiver:** An explicitly approved exception is recorded with its justification and scope.

A waiver does not automatically establish competency or replace missing assessment evidence.

### Gate Record

| Gate | Date | Decision | Evidence or notes |
|---|---|---|---|
| Stage 1 | | | |
| Stage 2 | | | |
| Stage 3 | | | |
| Stage 4 | | | |
| Stage 5 / Final | | | |

Detailed module exit criteria must be established in the corresponding module specifications. Stage gates cannot replace those specifications or create alternative assessment requirements.

## Programme Status

### Established

- 17 modules across five stages.
- 72-week core programme planning baseline.
- Six-week Foundation Pathway.
- C++23 as the primary language.
- Linux x86-64 as the primary platform.
- Clang as the primary compiler, with GCC compatibility checks.
- Rust and Zig as supporting systems languages.
- A measured, persistent network key-value server as the capstone.
- Kernel development excluded from the Wireframe core programme.

### Planned

- Develop detailed specifications for M01–M17, including learning objectives, deliverables, dependencies and exit criteria.
- Validate module durations and workload assumptions against the completed specifications and actual learner workload.

The 72-week duration remains a planning baseline until this validation is complete.

### Unresolved

**Integration with the Systems Engineering Programme**

The relationship between Wireframe and the separate Systems Engineering Programme requires an explicit decision before any integration-related curriculum changes are made.

The available approaches are:

- **Parallel:** Deliver both programmes independently without changing their existing structures.
- **Remap:** Transfer M08–M10 to the Systems Engineering Programme networking block and M12–M15 to its languages block, with the associated ownership and scope changes documented.
- **Drop:** Keep Wireframe independent and formally record the decision not to integrate.

No integration changes should be made until this decision is recorded.

## Change Log

| Date | Change | Reason | Modules |
|---|---|---|---|
| | | | |
