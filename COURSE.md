# Wireframe

A 17-module Linux systems development programme from HETFS, covering C++, Linux internals, Rust and Zig.

[Scope](#scope) · [Rules](#rules) · [Prerequisites](#prerequisites) · [Environment](#environment) · [Dashboard](#dashboard) · [Stage 1](#stage-1-meet-the-machine) · [Stage 2](#stage-2-talk-to-the-kernel) · [Stage 3](#stage-3-scale-without-dying) · [Stage 4](#stage-4-rust-zig-and-safety) · [Stage 5](#stage-5-capstone) · [Logs](#logs)

## Scope

The learner designs, implements, debugs, profiles and hardens Linux software, ending with a measured, persistent network service.

Out of scope: distribution administration, orchestration, HPC, GPU, Python and certification preparation.

| Component | Planning baseline | Workload |
| --- | ---: | --- |
| [Foundation Pathway](module-00/index.md) | 6 weeks | 10 hours per week (60 hours) |
| Core programme | 72 weeks | 10–15 hours per week |
| Combined | 78 weeks | |

Week counts are estimates, not deadlines or completion caps. Learners may finish the foundation earlier or need longer.

## Rules

- A module is **Done** only when every deliverable and exit criterion is verified.
- Complete each stage gate before starting the next stage.
- Record waivers, swaps and scope changes in the change log.
- Track status, dates and hours only in the dashboard.
- C++ is the primary language unless a module requires Rust or Zig.
- Learners are not required to write C. Use Linux and POSIX interfaces from C++.
- Pin stable tool releases to exact versions. Do not use nightly, preview or release-candidate builds, or unstable features.
- Retest affected exercises before adopting a newer release.
- Record release incompatibilities and their impact. Do not silently downgrade.
- Do not weaken an assessment requirement to complete a module.
- Record skipped and unsupported tests with reasons. A skipped test is not a pass.

## Prerequisites

Entry requires all three foundation projects and **Competent** decisions for all 28 competencies, as defined in the [Foundation Pathway](module-00/index.md).

Advanced templates, in-depth move semantics, custom allocators, concurrency and system-call programming are not entry requirements.

## Environment

The [laboratory specification](LABORATORY.md) defines versions, execution environments, permissions and checks.

| Decision | Choice |
| --- | --- |
| Platform | Linux, x86-64 primary |
| C++ | C++23 |
| Compilers | Clang primary, GCC compatibility check |
| Rust and Zig | Stable releases, exact versions |
| Privileges | Least required; document, approve and restore changes |

## Dashboard

Status: ☐ Not started · ◐ In progress · ⛔ Blocked · ☑ Done

| ID | Module | Stage | Weeks | Needs | Status | Started | Done | Hours |
| --- | --- | ---: | ---: | --- | --- | --- | --- | ---: |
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

| Stage | Modules | Weeks |
| --- | --- | ---: |
| 1: Meet the machine | M01–M03 | 12 |
| 2: Talk to the kernel | M04–M07 | 16 |
| 3: Scale without dying | M08–M11 | 15 |
| 4: Rust, Zig and safety | M12–M15 | 18 |
| 5: Capstone | M16–M17 | 11 |

| Gate | Date | Decision (proceed, repeat, waiver) |
| --- | --- | --- |
| Stage 1 | | |
| Stage 2 | | |
| Stage 3 | | |
| Stage 4 | | |
| Final | | |

## Status

**Established:** 17 modules, five stages and a 72-week core baseline.

**Planned:** Validate module durations and dependencies against detailed specifications and actual workload.

**Unresolved**

- The M12 boot path (Limine, stable Rust, target and QEMU) needs a working prototype.
- Integration with the separate Systems Engineering Programme. Choose one and record it in the change log:
  - [ ] **Parallel:** run both unchanged.
  - [ ] **Remap:** move M08–M10 to its networking block and M12–M15 to its languages block; omit other modules.
  - [ ] **Drop:** do not integrate; record the reason.

## Logs

### Change log

| Date | Change | Reason | Modules |
| --- | --- | --- | --- |
| | | | |
