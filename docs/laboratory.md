<!-- FILE: docs/index.md -->
# Wireframe

A 17-module Linux systems development programme from HETFS, covering C++, Linux internals, Rust and Zig.

Workload: 51 weeks at 10–15 hours per week. Week counts are estimates, not deadlines.

Scope · Rules · Prerequisites · Environment · Laboratory · Dashboard · Stage 1 · Stage 2 · Stage 3 · Stage 4 · Stage 5 · Logs

## Scope

The learner will design, implement, debug, profile and harden Linux software, ending with a measured, persistent network service.

Out of scope: distribution administration, orchestration, HPC, GPU and Python. Wireframe is not a certification or exam-preparation course.

It is separate from the Systems Engineering Programme.

Unresolved: programme mapping. This decision must be recorded before the programme is integrated with the Systems Engineering Programme.

- [ ] Parallel: run Wireframe alongside the Systems Engineering Programme without changing either curriculum.
- [ ] Remap: move M08–M10 to the networking block and M12–M15 to the languages block; drop the remaining Wireframe modules from the integrated programme.
- [ ] Drop: do not integrate Wireframe into the Systems Engineering Programme. Record the reason in the change log.

## Rules

- A module is Done only when every deliverable and exit criterion is checked and verified.
- Complete a stage gate before starting the next stage.
- Record waivers, swaps and scope changes in the change log.
- Track status, dates and hours only in the dashboard.
- Pin the latest stable release of each tool at programme start; keep the pin unless a version-bump is approved. No nightly, development, preview, release-candidate or unstable builds.
- If the pinned stable tool does not work for an exercise, mark it unsupported. Do not substitute an older release.
- Do not weaken an assessment requirement to complete a module.
- Record unsupported capabilities and skipped tests with their reasons. A skipped test is not a passing test.

## Prerequisites

- [ ] C++: multi-file programs, references, templates, classes, `std::vector`, `std::string`
- [ ] Linux: shell, package management, `man`, `grep`, `find`, `ps`, `journalctl`, `systemctl`
- [ ] Git basics
- [ ] How source becomes object files and executables

For gaps, use a C++ course, an LFCS-level Linux course or *CS:APP* Chapter 1.

## Environment

See the [laboratory specification](laboratory.md) for versions, execution environments, permissions, additional dependencies and checks.

| Decision | Choice |
|---|---|
| Platform | Linux; x86-64 primary |
| C++ | C++20, chosen deliberately; tool-version rules do not change the language standard |
| Compilers | Clang primary; GCC compatibility check |
| Rust and Zig | Latest stable releases |
| Privileges | Least required; document, approve and restore changes |

**Compiler choice.** Clang is primary because it has the most complete sanitizer suite (M03, M15), ships `clang-tidy`, `clang-format` and the static analyzer, and has kernel parity with GCC. GCC runs as a compatibility check in M01. Rust and Zig use their own toolchains and are unaffected by the choice.

## Laboratory

The laboratory implementation — pinned toolchain, container and QEMU planes, exercise template, per-module constraints, assessment model and CI — is specified in [laboratory.md](laboratory.md).

Deliverable paths in the module cards below are written as `Mxx/README.md` for brevity. The full path is `labs/module-XX/exercise-NN/README.md`, per the exercise template in the laboratory specification.

## Dashboard

Status: ☐ Not started · ◐ In progress · ⛔ Blocked · ☑ Done

| ID | Module | Stage | Weeks | Needs | Status | Started | Done | Hours |
|---|---|---|---|---|---|---|---|---|
| M01 | Toolchain and build pipeline | 1 | 2 | — | ☐ | | | |
| M02 | Memory and ownership in C++ | 1 | 3 | — | ☐ | | | |
| M03 | Debugging and sanitizers | 1 | 3 | — | ☐ | | | |
| M04 | Files, FDs and syscalls | 2 | 3 | — | ☐ | | | |
| M05 | Processes, signals, job control | 2 | 3 | — | ☐ | | | |
| M06 | Virtual memory and page faults | 2 | 3 | — | ☐ | | | |
| M07 | Threads and atomics | 2 | 2 | M03 | ☐ | | | |
| M08 | Sockets and TCP | 3 | 3 | — | ☐ | | | |
| M09 | Event loops with epoll | 3 | 3 | M08 | ☐ | | | |
| M10 | io_uring | 3 | 3 | M09 | ☐ | | | |
| M11 | Observability | 3 | 2 | M09 | ☐ | | | |
| M12 | Rust ownership and `no_std` | 4 | 5 | Stage 3 gate | ☐ | | | |
| M13 | Rust async and FFI | 4 | 3 | M12 | ☐ | | | |
| M14 | Zig | 4 | 3 | — | ☐ | | | |
| M15 | Hardening and fuzzing | 4 | 2 | M03, M08 | ☐ | | | |
| M16 | Build the kv-server | 5 | 4 | M08, M09 | ☐ | | | |
| M17 | Attack, optimize, document | 5 | 4 | M11, M15, M16 | ☐ | | | |

M12 takes 3 weeks if Rustlings is already complete (total: 49). The M11 stretch adds about a week; other stretches are not estimated.

| Gate | Date | Decision (proceed, repeat, waiver) |
|---|---|---|
| Stage 1 | | |
| Stage 2 | | |
| Stage 3 | | |
| Stage 4 | | |
| Final | | |

## Stage 1: Meet the machine

### M01: Toolchain and build pipeline

**Goal:** compile, link and inspect binaries.

**Topics**

- [ ] Separate compilation and compiler flags
- [ ] Static and dynamic linking
- [ ] ELF sections, segments and symbols
- [ ] `nm`, `objdump`, `readelf`, `ldd`
- [ ] Make, CMake, linker scripts and entry points
- [ ] Target triples, sysroots and cross-compilation
- [ ] Generated assembly

**Deliverables**

- [ ] C++ program with at least three translation units
- [ ] One Makefile with dynamic, static and freestanding builds
- [ ] Clang builds, with GCC checks where applicable
- [ ] Documented startup code, linker setup and runtime assumptions for the freestanding build
- [ ] `M01/README.md` with annotated binary inspection

**Exit criteria**

- [ ] Explain the path from `.cpp` to running process
- [ ] Identify own function in disassembly
- [ ] Explain link-time and runtime addresses
- [ ] Explain the binary's ELF sections

**Resources:** *CS:APP* Ch. 7; `man 5 elf`, `man ld`

### M02: Memory and ownership in C++

**Goal:** manage resources without leaks or dangling references.

**Topics**

- [ ] Stack, heap and object lifetime
- [ ] RAII and the Rule of 0/3/5
- [ ] Move semantics and smart pointers
- [ ] Arena allocation and placement new
- [ ] Error codes, exceptions and `noexcept`

**Deliverables**

- [ ] Move-only RAII `Buffer`
- [ ] Bump-pointer arena
- [ ] Tests for moves, leaks and destructor order
- [ ] `M02/README.md` tracing object lifetimes

**Exit criteria**

- [ ] Predict destructor order
- [ ] Explain moved-from state
- [ ] Write a correct Rule-of-0 class

**Resources:** *Effective Modern C++*; cppreference

### M03: Debugging and sanitizers

**Goal:** find bugs with debugging and analysis tools.

**Topics**

- [ ] GDB breakpoints, watchpoints, backtraces and memory inspection
- [ ] Core dumps and `coredumpctl`
- [ ] AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer
- [ ] Valgrind Memcheck
- [ ] Crash minimization

**Deliverables**

- [ ] Program with use-after-free, out-of-bounds write, signed overflow and data race bugs
- [ ] `run_sanitizers.sh` with separate ASan, UBSan, TSan and Valgrind runs
- [ ] One crash diagnosed from a core dump
- [ ] `M03/README.md` with tool, message and root cause for each bug

**Exit criteria**

- [ ] Find a reproducible segfault's cause in under 10 minutes
- [ ] Explain what ASan does at compile time and runtime
- [ ] Explain what UBSan can miss
- [ ] Explain why sanitizers need separate builds

**Resources:** GDB manual; Clang sanitizer docs; Valgrind manual

### Stage 1 gate

- [ ] M01–M03 are Done
- [ ] First-five-minutes debugging checklist is written

## Stage 2: Talk to the kernel

### M04: Files, FDs and syscalls

**Goal:** understand the user/kernel boundary.

**Topics**

- [ ] User mode, kernel mode and the syscall ABI
- [ ] `open`, `read`, `write`, `lseek`, `stat`, `dup`, `fcntl`
- [ ] stdio buffering versus raw syscalls
- [ ] `strace`
- [ ] FD inheritance and `FD_CLOEXEC`
- [ ] `errno`, partial I/O and `EINTR`

**Deliverables**

- [ ] `cat` clone with multiple files, `-n` and stdin
- [ ] Raw syscall and stdio versions
- [ ] Error handling for every syscall
- [ ] `M04/README.md` comparing `strace -c` results

**Exit criteria**

- [ ] Predict a simple program's main syscalls
- [ ] Explain FD inheritance across `fork` and `exec`
- [ ] Explain short reads

**Resources:** *TLPI* Ch. 4–5; *OSTEP* Ch. 39; `man 2 syscall`

### M05: Processes, signals and job control

**Goal:** control processes as a shell does.

**Topics**

- [ ] `fork`, `exec`, `waitpid`, pipes and `clone`
- [ ] Zombies and orphans
- [ ] Sessions, process groups, `setpgid`, `tcsetpgrp`
- [ ] `SIGINT`, `SIGTSTP`, `SIGCONT`, `SIGTTIN`, `SIGTTOU`, `SIGHUP`
- [ ] `sigaction`, masks and async-signal safety
- [ ] `exit` versus `_exit`
- [ ] `/proc/<pid>` and `prctl`

**Deliverables**

- [ ] Shell with pipelines, background jobs, `cd` and `jobs`
- [ ] Terminal control that protects the shell from `Ctrl-C` and `Ctrl-Z`
- [ ] Reaping loop with no persistent zombies under stress

**Exit criteria**

- [ ] Explain how zombies arise and are reaped
- [ ] Explain terminal handoff and `SIGTTOU`
- [ ] Explain why `printf` is unsafe in a signal handler
- [ ] Control what happens to jobs when the shell exits

**Resources:** *TLPI* Ch. 20–22, 24–27, 34, 44; `man 3 tcsetpgrp`

### M06: Virtual memory and page faults

**Goal:** reason about address spaces.

**Topics**

- [ ] Page tables, TLBs and address layout
- [ ] `/proc/<pid>/maps` and `smaps`
- [ ] `mmap`, `MAP_SHARED`, `MAP_PRIVATE`, `mprotect`
- [ ] Demand paging, copy-on-write, minor and major faults
- [ ] `getrusage`, `mlock` and page cache eviction

**Eviction procedure** (disk-backed filesystem, not tmpfs)

1. `fsync` the file.
2. Unmap it.
3. Request eviction with `posix_fadvise(..., POSIX_FADV_DONTNEED)`; this is advisory.
4. Only if needed, and with approval, run `sync` and write `3` to `/proc/sys/vm/drop_caches`. This affects the whole system.
5. Map, access and measure.

**Deliverables**

- [ ] `MAP_SHARED` write, evict, remap and read program that reports faults
- [ ] `read`/`write` versus `mmap` timings with cache conditions stated
- [ ] Guard page that causes `SIGSEGV`
- [ ] `M06/README.md` with an annotated memory map and results

**Exit criteria**

- [ ] Explain why touching one byte does not commit a whole allocation
- [ ] Explain minor and major faults
- [ ] Explain copy-on-write
- [ ] Explain the effect of cache state and readahead

**Resources:** *OSTEP* Ch. 13–22; *CS:APP* Ch. 9; `man 2 mmap`

### M07: Threads and atomics

**Goal:** write correct concurrent code.

**Topics**

- [ ] Threads, mutexes and condition variables
- [ ] Atomics and compare-exchange
- [ ] Relaxed, acquire/release and sequentially consistent ordering
- [ ] Happens-before, data races and race conditions
- [ ] False sharing, futexes and CPU affinity

**Deliverables**

- [ ] Lock-free single-producer, single-consumer (SPSC) ring buffer
- [ ] One-producer, one-consumer stress test with checksums
- [ ] Repeated TSan-clean runs
- [ ] `M07/README.md` justifying each memory order

**Stretch:** multi-producer, multi-consumer queue with matching tests.

**Exit criteria**

- [ ] Justify every memory order
- [ ] Explain why a data race is undefined behavior
- [ ] Explain condition variable predicates
- [ ] Explain what a second producer breaks

**Resources:** *C++ Concurrency in Action* Ch. 1–5; *OSTEP* Ch. 25–31; `man 2 futex`

### Stage 2 gate

- [ ] M04–M07 are Done
- [ ] Explain how a syscall differs from a function call

## Stage 3: Scale without dying

### M08: Sockets and TCP

**Goal:** handle partial I/O, timeouts and resets.

**Topics**

- [ ] Socket API and byte order
- [ ] TCP lifecycle, `TIME_WAIT`, `SO_REUSEADDR`
- [ ] Framing and partial reads and writes
- [ ] Non-blocking I/O and `TCP_NODELAY`
- [ ] Timeouts, `SIGPIPE`, resets and DNS failures
- [ ] `ss`, `ip` and `/proc/net`

**Deliverables**

- [ ] Length-prefixed echo server and client
- [ ] Graceful shutdown on `SIGINT`
- [ ] Random-input harness with no crashes
- [ ] `M08/README.md` explaining message boundaries

**Exit criteria**

- [ ] Explain why one `write()` is not one `read()`
- [ ] Handle partial writes without a helper library
- [ ] Explain `TIME_WAIT` and `SO_REUSEADDR`

**Resources:** *Beej's Guide*; *TLPI* Ch. 56–61; `man 7 tcp`

### M09: Event loops with epoll

**Goal:** serve many connections from one thread.

**Topics**

- [ ] `select`, `poll`, `epoll`
- [ ] Level- and edge-triggered events
- [ ] Connection state machines, timers and deferred close
- [ ] Backpressure and FD limits
- [ ] `eventfd` and `signalfd`
- [ ] Load generation and p50/p99 latency

**Deliverables**

- [ ] Echo server with 1,000 concurrent connections
- [ ] Edge-triggered drain bug reproduced and fixed
- [ ] Load generator and results at 10, 100 and 1,000 connections
- [ ] `M09/README.md` with a state diagram

**Exit criteria**

- [ ] Explain the drain bug
- [ ] Explain how backpressure contains slow clients
- [ ] Defend a trigger mode

**Resources:** `man 7 epoll`; "The C10K Problem"; libuv source

### M10: io_uring

**Goal:** use completion-based I/O.

**Topics**

- [ ] Submission and completion queues
- [ ] liburing and linked operations
- [ ] Registered files and fixed buffers
- [ ] Completion errors and full queues
- [ ] Runtime support and security restrictions
- [ ] Choosing between io_uring, `epoll` and `read`/`write`

**Deliverables**

- [ ] liburing file copier
- [ ] Repeatable benchmark against `read`/`write`
- [ ] `M10/README.md` with request lifecycle and fixed-buffer results

**Stretch:** io_uring TCP echo server, required before using io_uring in M16.

**Exit criteria**

- [ ] Explain the request lifecycle and full queues
- [ ] Explain why io_uring can be slower for small workloads
- [ ] Explain registration costs and benefits

**Resources:** liburing docs; "Efficient IO with io_uring"; `man 7 io_uring`

### M11: Observability

**Goal:** show where time goes.

**Topics**

- [ ] `perf stat`, `record`, `report`
- [ ] Call graphs, symbols and inlining
- [ ] Flame graphs
- [ ] `/proc`, `/sys` and the USE method
- [ ] `perf` permissions and `ftrace`

**Deliverables**

- [ ] Flame graphs from three M09 load runs
- [ ] `M11/README.md` with three hotspots and one attempted fix
- [ ] Personal `perf` cheat sheet

**Stretch:** answer one workload question with `bpftrace`.

**Exit criteria**

- [ ] Answer "where is the time going?" with data
- [ ] Explain how inlining affects profiles
- [ ] Explain what `perf_event_paranoid` permits and why it matters
- [ ] Choose between `perf`, tracing and instrumentation

**Resources:** *Systems Performance* Ch. 4–5, 13; FlameGraph scripts

### Stage 3 gate

- [ ] M08–M11 are Done
- [ ] Benchmarks run from a script
- [ ] Compare blocking, `epoll` and io_uring designs

## Stage 4: Rust, Zig and safety

### M12: Rust ownership and `no_std`

**Goal:** apply Rust ownership to a freestanding kernel.

**Boot architecture:** use the Limine boot protocol, the stable Rust target `x86_64-unknown-none` and QEMU. The kernel is built as an ELF image for the bootloader. QEMU TCG is the required execution path; KVM is optional.

The boot path must pass a prototype test before the laboratory implementation is considered validated. Do not use custom target JSON with `build-std`, nightly Rust or `RUSTC_BOOTSTRAP`.

Full technical constraints — Limine version, serial output, linker configuration, allowed/forbidden Rust features — are in [laboratory.md §8.12](laboratory.md#812-m12--rust-no_std-and-kernel-boot).

**Topics**

- [ ] Ownership, borrowing and lifetimes
- [ ] `Result`, `Option`, traits and `Drop`
- [ ] `core`, `alloc` and `std`
- [ ] Panic handlers and global allocators
- [ ] `unsafe` and soundness
- [ ] Stable freestanding targets and the Limine-to-QEMU boot flow

**Deliverables**

- [ ] Stable Rust `no_std` ELF kernel that boots in QEMU through Limine and prints to the serial console
- [ ] Panic handler that prints a diagnostic and halts
- [ ] Documented boot protocol handoff and kernel entry path
- [ ] `M12/README.md` listing unavailable or replaced `std` facilities and explaining the allocator strategy

**Exit criteria**

- [ ] Explain why this kernel cannot use `std`
- [ ] Justify one `unsafe` block
- [ ] Explain when `Drop` does not run
- [ ] Explain the bootloader handoff and path to the kernel entry point

**Resources:** *The Rust Programming Language*; Rustlings; Limine boot protocol documentation; os.phil-opp.com first four posts (reading only, as its build uses nightly)

### M13: Rust async and FFI

**Goal:** interoperate with C++ and reason about async code.

**Topics**

- [ ] C ABI, `#[repr(C)]`, `#[unsafe(no_mangle)]`
- [ ] `bindgen`, `cbindgen`, `cxx`
- [ ] FFI ownership, errors and panics
- [ ] `Send`, `Sync`, `Future`, `Pin`
- [ ] Executors and Clippy

**Deliverables**

- [ ] Rust library called from C++
- [ ] Async echo server with graceful shutdown
- [ ] `M13/README.md` with the ownership contract for each export
- [ ] Soundness argument for one `unsafe` block

**Exit criteria**

- [ ] Explain why a wrapper is sound
- [ ] Explain who frees returned memory
- [ ] Explain why `Pin` exists

**Resources:** *The Rustonomicon*; bindgen and cxx docs; Tokio tutorial

### M14: Zig

**Goal:** practise explicit allocation and compile-time programming.

**Topics**

- [ ] Optionals, error unions, `defer`, `errdefer`
- [ ] `comptime`
- [ ] Page, debug, arena and fixed-buffer allocators
- [ ] `zig build`, `zig cc`, `zig test`
- [ ] C interop with `addTranslateC`
- [ ] Freestanding, glibc and musl targets

**Deliverables**

- [ ] One code path run with two allocators
- [ ] C library called through translated headers
- [ ] Zig version recorded in the manifest
- [ ] `M14/README.md` justifying each allocation site

**Stretch:** boot a minimal Zig kernel in QEMU.

**Exit criteria**

- [ ] Identify every allocation site
- [ ] Compare `comptime` with C++ templates
- [ ] Explain the costs and benefits of explicit control flow

**Resources:** Zig language and build docs for the pinned version

### M15: Hardening and fuzzing

**Goal:** attack your own parser.

**Topics**

- [ ] How memory errors become vulnerabilities
- [ ] ASLR, NX, canaries, PIE, RELRO
- [ ] `seccomp`, `no_new_privs`, Landlock
- [ ] libFuzzer (default, ships with Clang) or AFL++ (stretch)
- [ ] Crash triage and regression tests

**Deliverables**

- [ ] Fuzz target for the M08 parser
- [ ] One bug found, minimized and fixed
- [ ] Regression test
- [ ] `M15/README.md` with trigger, root cause and fix

If no real bug appears, seed one and label it as seeded.

**Exit criteria**

- [ ] Explain how a memory bug can lead to code execution
- [ ] Explain coverage-guided fuzzing
- [ ] Explain the limits of hardening

**Resources:** libFuzzer and AFL++ docs; kernel seccomp filter docs

### Stage 4 gate

- [ ] M12–M15 are Done
- [ ] Justify Rust, Zig or C++ for a given component

## Stage 5: Capstone

### M16: Build the kv-server

**Goal:** build a persistent Redis-style server.

**Requirements**

- [ ] `SET`, `GET`, `DEL`, `EXPIRE` over a RESP subset
- [ ] Incremental parser
- [ ] `epoll`; io_uring only if the M10 stretch is complete
- [ ] Append-only log with replay
- [ ] Absolute expiry times, with lazy and active removal
- [ ] 1,000 concurrent connections
- [ ] Configuration and logging
- [ ] `SIGHUP` reload and `SIGTERM` graceful shutdown

Optional: `sd_notify` readiness with a `Type=notify` unit.

Full persistence, durability and test constraints — log format, fsync policy, corruption handling, failure tests — are in [laboratory.md §8.16](laboratory.md#816-m16--kv-server).

**Durability contract**

A successful `write()` means the kernel accepted the bytes. It does not, by itself, mean that the data has reached durable storage.

In every mode:

- Append the complete serialized record before acknowledging the mutation.
- Handle partial writes and `EINTR`.
- Treat an unrecoverable append error as a persistence failure. Stop accepting writes rather than appending new records after a potentially incomplete record.
- Report synchronous persistence failures to the client.
- Do not claim power-loss durability from process-termination tests.

| fsync setting | Process killed (SIGKILL), kernel remains running | Kernel crash or power loss |
|---|---|---|
| `no` | Acknowledged writes remain in the kernel's page cache and are normally available after process restart | Unsynchronized data may be lost |
| `everysec` | Acknowledged writes remain in the kernel's page cache and are normally available after process restart | Recent data may be lost; one second is a target, not a guaranteed bound |
| `always` (fsync before acknowledging) | Acknowledged writes remain available after process restart | Acknowledged writes survive if the filesystem and storage device correctly honor synchronization and flush requests |

**Additional requirements**

- [ ] Synchronize the parent directory after creating the log file.
- [ ] Detect and discard an incomplete final record during replay.
- [ ] Treat corruption in the middle of the log as an error. Do not silently skip it.
- [ ] Report write and synchronous `fsync` errors to the client.
- [ ] After a background `fsync` failure, stop accepting writes and log the error.
- [ ] Document the exact acknowledgement and synchronization behavior of each mode.

`SIGKILL` does not test power-loss durability. A process-termination test and a kernel-crash or power-loss test must be reported separately.

**Deliverables**

- [ ] Working server
- [ ] Recovery tests, including incomplete final records and middle-of-log corruption
- [ ] Tests for write and synchronization failures
- [ ] Throughput, p99 latency and memory benchmarks
- [ ] `M16/README.md` with architecture, decisions, fsync semantics, tested failures and gaps

**Exit criteria**

- [ ] Server recovers after `SIGKILL`
- [ ] Event loop and threading choices are supported by measurements
- [ ] Explain process-crash versus power-loss durability and the limits of each
- [ ] Explain how the server behaves after an unrecoverable persistence error

**Resources:** Redis protocol and persistence docs; M08–M10 work

### M17: Attack, optimize, document

**Goal:** break, measure and improve the server.

**Topics**

- [ ] RESP parser fuzzing
- [ ] Connection churn, slow clients, oversized and malformed input
- [ ] Profiling under load
- [ ] Running under `seccomp` and `no_new_privs`

**Deliverables**

- [ ] Security report: attack surface, findings, fixes, residual risk
- [ ] Verification of the active seccomp policy
- [ ] Hottest path optimized, with matching before and after benchmarks
- [ ] 3–5 page engineering report
- [ ] 10-minute presentation, delivered or recorded

**Stretch:** sustain 10,000 concurrent connections.

**Exit criteria**

- [ ] Show a reproducible improvement
- [ ] Defend the major decisions
- [ ] Identify three future changes

**Resources:** M11 and M15 tooling

### Final gate

- [ ] M16 and M17 are Done
- [ ] All 17 retrospectives are written
- [ ] Three next steps are documented

## Logs

Keep weekly notes in `logs/week-NN.md`.

```markdown
## Week NN (dates)

- Module:
- Done:
- Blocked by:
- Learned:
- Next action:

Module retrospective (on completion):
- Harder than expected:
- Do differently:
- Now understand:
```

### Change log

| Date | Module | Change | Reason | Consequence |
|---|---|---|---|---|
| | | | | |

### Allowed swaps

Check dependencies and update the dashboard before approving a swap.

| Swap | Consequence |
|---|---|
| M10 to eBPF | Redefine M10; M16 uses `epoll` |
| M12 to RISC-V | New target, boot path and QEMU setup |
| M13 Tokio to Embassy | Firmware deliverable; review scope and assessment |
| M16 to Linux character driver | Redefine M16 and M17 |

---

<!-- FILE: docs/laboratory.md -->
# Wireframe Laboratory Specification

Status: Design specification
Platform: Linux only
Primary architecture: x86-64
Versions checked: 2026-12-30

## 1. Scope

This document defines the laboratory tools, execution environments, version requirements, safety constraints, and validation procedures for the Wireframe programme.

The curriculum defines learning objectives, module order, stage gates, and assessment requirements. This document defines the technical environment used to implement and verify those objectives.

The laboratory must provide:

- Reproducible development environments.
- Explicit and verifiable tool versions.
- Safe, repeatable setup procedures.
- Native, container, and virtual-machine execution options.
- Automated checks for supported capabilities.
- Clear reporting of unsupported and skipped tests.
- Evidence that laboratory exercises behave as documented.

The laboratory must not silently modify the host system or install software during normal startup.

## 2. Version policy

### 2.1 Versioning rules

- Use stable upstream releases.
- Do not use nightly, development, preview, release-candidate, or experimental releases.
- Do not use nightly-only language or tool features, including through `RUSTC_BOOTSTRAP`.
- Pin exact versions in the laboratory manifest.
- Laboratory startup must never upgrade installed tools.
- Do not silently substitute older distribution packages.
- Prefer official upstream binaries or build from verified release sources.
- Verify downloads using upstream checksums or signatures where provided.
- Record architecture and platform requirements for every tool.
- Document tools that require kernel features or elevated permissions.
- Review version changes before updating the manifest.

"Latest stable" means the latest stable upstream release verified on the recorded check date. It does not mean that laboratory startup should automatically install the newest release.

A scheduled CI job may report newer releases. Updating the manifest requires a reviewed change and compatibility testing.

### 2.2 Manifest: `tooling/versions.env`

```
VERSIONS_CHECKED=2026-12-30
CLANG_VERSION=23.1.8       # includes libFuzzer and sanitizers
GCC_VERSION=16.2.0
RUST_VERSION=1.101.0
ZIG_VERSION=0.17.1
QEMU_VERSION=11.2.0
LIBURING_VERSION=2.15
GDB_VERSION=18.1
VALGRIND_VERSION=3.28.1
STRACE_VERSION=7.3
BPFTRACE_VERSION=0.27.1
AFLPP_VERSION=5.05c
CMAKE_VERSION=4.5.2
NINJA_VERSION=1.13.2
```

This manifest is the proposed baseline, not proof that every tool has passed compatibility testing.

Before implementation is considered complete:

- Verify every version against its official upstream release source.
- Verify the release artifact for the target architecture.
- Verify checksums or signatures where available.
- Test the toolchain together in the supported environment.
- Record any unavailable platform or compatibility limitation.

The manifest must not contain floating versions such as `latest`, version ranges, or unpinned Git branches.

### 2.3 Other dependencies

| Dependency | Rule |
|---|---|
| Rust crates | Stable releases; exact dependency resolution recorded in `Cargo.lock` |
| Container base image | Stable distribution release; image pinned by digest |
| CI actions | Stable release; pinned by full commit SHA |
| Guest kernel | Stable kernel release; exact version recorded |
| `perf` | Must match the running kernel |
| `make` | Exact version recorded after verification |
| Binutils | Exact version recorded after verification |
| ShellCheck | Exact version recorded after verification |
| Vale | Exact version recorded after verification |
| Markdown linters | Exact version recorded after verification |
| Other dependencies | Add to the manifest before first use |

**AFL++ licensing.** AFL++ is AGPL-3.0-or-later. The Wireframe repository does not redistribute AFL++ binaries; container and VM images install it from an upstream package. Any container or VM image that *does* redistribute AFL++ must carry the AGPL notice and comply with its source-availability obligation. This is why libFuzzer is the default in M15: it ships with Clang under Apache-2.0-with-LLVM-exceptions, avoiding the AGPL concern for the default path. AFL++ is the stretch option.

The host kernel is not changed by laboratory tooling. Capability checks must report the running kernel version and any missing features.

### 2.4 Version compatibility

A version being available upstream does not prove that it works with the complete laboratory.

Compatibility validation must cover:

- Compiler and linker integration.
- C and C++ build configurations.
- Rust stable toolchain and target support.
- Zig build compatibility.
- QEMU boot and execution.
- Debugger integration.
- Sanitizer and memory-checking tools.
- Kernel-dependent facilities such as `io_uring`, eBPF, and `perf`.
- Container image reproducibility.
- CI execution.

A compatibility failure must be documented. Do not silently downgrade a dependency to make a check pass.

## 3. Repository layout

```
wireframe/
├── .github/
│   └── workflows/
│       ├── documentation.yml
│       └── laboratory.yml
├── docs/
│   ├── index.md
│   └── laboratory.md
├── labs/
│   └── module-NN/
├── tooling/
│   ├── versions.env
│   ├── doctor.sh
│   ├── bootstrap.sh
│   ├── check.sh
│   ├── container/
│   │   └── Containerfile
│   └── vm/
│       ├── build.sh
│       ├── run.sh
│       └── README.md
├── tests/
│   ├── tooling/
│   └── infrastructure/
├── Makefile
├── README.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
```

The repository structure separates:

- Curriculum and laboratory documentation.
- Module exercises.
- Environment configuration.
- Virtual-machine infrastructure.
- Automated tests.
- CI validation.

Do not introduce additional directories without a clear ownership or implementation requirement.

## 4. Laboratory exercise template

Each exercise follows a consistent structure.

```
labs/module-01/exercise-01/
├── README.md
├── Makefile
├── src/
├── include/
├── tests/
├── expected/
└── scripts/
```

Each exercise `README.md` must document:

- Module and exercise identification.
- Learning objectives.
- Prerequisites.
- Required tools and versions.
- Concepts being investigated.
- Build instructions.
- Execution instructions.
- Test instructions.
- Expected results.
- Assessment criteria.
- Failure cases.
- Troubleshooting guidance.

Tests must cover successful execution and relevant failure cases.

Scripts must:

- Validate their inputs.
- Return meaningful exit codes.
- Avoid destructive operations.
- Report errors clearly.
- Avoid changing unrelated files or host configuration.
- Be safe to run repeatedly where applicable.

An exercise is not complete merely because its example program compiles. Its expected behaviour and assessment criteria must also be verified.

## 5. Execution environments

The laboratory supports three execution environments.

| Environment | Primary use | Limitations |
|---|---|---|
| Native Linux | System calls, debugging, performance, kernel interaction | Depends on host kernel, permissions, and hardware |
| Container | Repeatable builds and isolated userspace dependencies | Shares the host kernel |
| QEMU | Kernel development and boot experiments | KVM optional; TCG fallback required |

### 5.1 Native environment

Use the native environment when an exercise requires direct interaction with the host kernel or hardware.

Examples include:

- System calls and file descriptors.
- Process and signal behaviour.
- Thread scheduling.
- Virtual memory.
- Performance measurements.
- eBPF and kernel observability.
- `io_uring`.

Native exercises must report relevant host limitations.

### 5.2 Container environment

Containers provide a repeatable userspace environment for builds and tests.

Requirements:

- Containers must not run privileged by default.
- Mount only the directories required by an exercise.
- Do not expose unnecessary host devices.
- Do not expose host credentials or secrets.
- Pin the container image by digest.
- Keep host and container configuration separate.
- Do not assume that container isolation provides a separate kernel.

A container cannot independently validate kernel functionality that depends on the host kernel.

### 5.3 QEMU environment

QEMU provides the virtual-machine environment for kernel and boot experiments.

Requirements:

- QEMU must use the pinned version.
- QEMU TCG must work without hardware virtualization.
- KVM may be used when available.
- Serial output must be available for early boot diagnostics.
- Guest and host settings must remain separate.
- VM scripts must validate required files and arguments.
- VM scripts must not modify host boot configuration.

TCG is the required fallback. KVM is an optional performance enhancement.

### 5.4 Host system safety

The laboratory must not change host settings automatically.

The following operations require explicit approval:

- Changing `perf_event_paranoid`.
- Changing `io_uring_disabled`.
- Changing kernel parameters.
- Changing security policies.
- Loading kernel modules.
- Changing CPU frequency or power settings.
- Using `drop_caches`.
- Mounting or modifying filesystems.
- Changing bootloader configuration.

A diagnostic command must report the required permission or capability rather than attempting to grant it.

## 6. Laboratory tooling commands

The root Makefile exposes the following commands:

| Command | Behaviour |
|---|---|
| `make doctor` | Checks tool versions and host capabilities without modifying the system |
| `make bootstrap` | Validates configuration and creates required laboratory directories; installs nothing |
| `make check` | Runs all available laboratory checks |
| `make check MODULE=03` | Runs checks for one module and rejects invalid module identifiers |

### 6.1 Doctor statuses

`doctor.sh` uses these statuses:

| Status | Meaning |
|---|---|
| `OK` | Requirement is available and verified |
| `MISSING` | Required tool or dependency is unavailable |
| `MISMATCH` | Installed version does not match the manifest |
| `UNSUPPORTED` | Host or environment cannot provide the required capability |
| `WARNING` | Requirement is available but has a relevant limitation |

Each non-OK result must include:

- The affected tool or capability.
- The detected version or state.
- The expected version or requirement.
- The reason for the result.
- A practical remediation.

Version parsing must be tool-specific. Do not assume that every executable reports its version using the same format.

### 6.2 Exit codes

The laboratory commands use consistent exit-code semantics:

| Exit code | Meaning |
|---|---|
| 0 | All required checks passed |
| 1 | A required check failed |
| 2 | Invalid usage or configuration |
| 3 | One or more checks were skipped or unsupported; required checks passed |

A skipped test is not a passing test.

If a check cannot run because of missing permissions, unsupported hardware, or unavailable kernel functionality, report it as skipped or unsupported with a reason.

Do not convert skipped tests into successful results.

CI treats exit codes 0 and 3 as green-with-warning, and 1 and 2 as red.

## 7. Module environment map

| Module | Focus | Environment |
|---|---|---|
| M01 | Toolchain and build pipeline | Native or container |
| M02 | C++ memory and ownership | Native or container |
| M03 | Debugging and sanitizers | Native |
| M04 | Files and system calls | Native |
| M05 | Processes and signals | Native |
| M06 | Virtual memory | Native |
| M07 | Threads and atomics | Native |
| M08 | Sockets and TCP | Native or container |
| M09 | epoll event loops | Native or container |
| M10 | `io_uring` | Native |
| M11 | Observability | Native |
| M12 | Rust `no_std` and kernel boot | QEMU |
| M13 | Rust async and FFI | Native or container |
| M14 | Zig | Native or container |
| M15 | Hardening and fuzzing | Native |
| M16 | kv-server | Native or container |
| M17 | Attack, optimize, and document | Native or container |

The environment map identifies the normal execution environment. Individual exercises may require additional host capabilities, which must be documented.

## 8. Module-specific constraints

### 8.1 M01 — Toolchain and build pipeline

- Use the pinned compiler and linker versions.
- Document compilation and linking stages.
- Explain the difference between hosted and freestanding builds.
- Document startup code and linking requirements for freestanding programs.
- Verify build outputs rather than relying only on successful compiler exit codes.

### 8.2 M02 — C++ memory and ownership

- Use the project's selected stable C++ language standard.
- Document ownership and lifetime assumptions.
- Avoid undefined behaviour.
- Include tests for invalid lifetime and ownership scenarios.
- Use sanitizers where applicable.

### 8.3 M03 — Debugging and sanitizers

- Build sanitizer variants separately.
- Do not run Valgrind on sanitizer-instrumented binaries unless the exercise explicitly investigates that combination.
- Include debugger-based investigation.
- Preserve reproducible test inputs.
- Document sanitizer limitations and false positives.

### 8.4 M04 — Files and system calls

- Inspect system-call behaviour.
- Handle partial reads and writes.
- Handle `EINTR` where applicable.
- Check return values and error conditions.
- Document file descriptor ownership and cleanup.

### 8.5 M05 — Processes and signals

- Document process creation and termination.
- Handle child-process cleanup.
- Explain signal delivery and signal safety.
- Avoid unsafe operations inside signal handlers.
- Include failure and interruption tests.

### 8.6 M06 — Virtual memory

- Explain mappings, page faults, and memory protection.
- Distinguish virtual memory from physical memory.
- Treat `POSIX_FADV_DONTNEED` as a hint, not a guarantee.
- Flush and unmap data before measuring relevant cache behaviour.
- Document measurement limitations and environmental effects.

### 8.7 M07 — Threads and atomics

- Document shared-state ownership.
- Use appropriate synchronization.
- Explain memory ordering where atomics are used.
- Include race and concurrency tests.
- Do not assume that a successful run proves the absence of data races.

### 8.8 M08 — Sockets and TCP

- Document socket lifecycle and error handling.
- Handle partial sends and receives.
- Distinguish connection errors from protocol errors.
- Include timeout and disconnect tests.
- Avoid assuming that one `send()` or `recv()` corresponds to one complete application message.

### 8.9 M09 — epoll event loops

- Document file descriptor registration and removal.
- Explain level-triggered and edge-triggered behaviour.
- Handle nonblocking operations correctly.
- Include tests for partial I/O, connection closure, and event-loop termination.
- Avoid busy loops when no useful work is available.

### 8.10 M10 — io_uring

- Use the pinned liburing version.
- Check kernel support at runtime.
- Report unavailable or restricted `io_uring` capabilities.
- Document submission and completion queue behaviour.
- Handle asynchronous operation failures.
- Do not assume that all kernels expose the same `io_uring` features.

### 8.11 M11 — Observability

- Document the tools and kernel capabilities required.
- Match `perf` to the running kernel.
- Check eBPF and tracing permissions.
- Distinguish unavailable tracing capabilities from application failures.
- Include reproducible measurement procedures.

### 8.12 M12 — Rust `no_std` and kernel boot

Use the following architecture:

| Component | Decision |
|---|---|
| Boot protocol | Limine |
| Kernel language | Stable Rust |
| Rust target | `x86_64-unknown-none` |
| Kernel image | ELF |
| Emulator | QEMU |
| Required acceleration | TCG |
| Optional acceleration | KVM |
| Early diagnostics | Serial console |

The kernel must use stable Rust and the built-in `x86_64-unknown-none` target.

Requirements:

- Use a pinned Limine release.
- Pin the Limine protocol bindings.
- Build an ELF kernel image.
- Implement the required entry point and panic handler.
- Document the bootloader-to-kernel handoff.
- Configure serial output for early boot diagnostics.
- Verify successful boot under QEMU TCG.
- Test KVM separately when available.
- Document the linker configuration and memory layout.
- Keep bootloader configuration and kernel build configuration reproducible.

The following are not permitted:

- Nightly Rust.
- Custom target JSON.
- `build-std`.
- `RUSTC_BOOTSTRAP`.
- Nightly-only compiler features.

The built-in Rust target is Tier 2. Installing the target does not prove that the complete kernel, linker, bootloader, and emulator integration works.

The boot path is validated only when the prototype successfully builds and boots under QEMU TCG.

See `docs/index.md` M12 for the full deliverable list and exit criteria.

Official references:

- Rust `x86_64-unknown-none` target
- Limine bootloader
- Limine boot protocol

The *Writing an OS in Rust* tutorial may be used as supplementary reading. It is not the build specification for this project.

### 8.13 M13 — Rust async and FFI

- Use stable Rust.
- Do not use Miri or nightly Rust sanitizers as required laboratory dependencies.
- Document FFI ownership and lifetime rules.
- Document pointer validity and buffer lengths.
- Document error propagation.
- Document thread-safety requirements.
- Define how panics are handled across FFI boundaries.
- Include tests for invalid inputs and resource cleanup.

### 8.14 M14 — Zig

- Use the pinned stable Zig release.
- Use `addTranslateC`, not `@cImport`.
- Verify examples against the pinned compiler.
- Document C interoperability boundaries.
- Include build and execution tests.

### 8.15 M15 — Hardening and fuzzing

- Use libFuzzer or AFL++ directly.
- Do not use `cargo-fuzz` if it requires nightly Rust.
- Preserve reproducible fuzzing inputs.
- Document the target, corpus, runtime limits, and findings.
- Include regression tests for discovered defects.
- Review the licences of fuzzing tools and components before redistribution.

**Fuzzer choice.** libFuzzer is the default because it ships with Clang under Apache-2.0-with-LLVM-exceptions — no additional licence, no extra install, and it matches the pinned compiler. AFL++ is the stretch option; the AGPL licensing note in §2.3 explains why the default avoids it.

### 8.16 M16 — kv-server

The server must document its persistence and durability contract.

Requirements:

- Define the log record format.
- Append complete serialized records before acknowledging mutations.
- Handle partial writes and `EINTR`.
- Treat unrecoverable append failures as a reason to stop accepting writes.
- Document the configured synchronization policy.
- Distinguish process termination from kernel crash and power loss.
- Synchronize the parent directory after creating the log file.
- Reject corruption in the middle of the log.
- Handle an incomplete final record according to the documented recovery policy.
- Report write and synchronization errors to clients.
- Stop accepting writes after an unrecoverable background synchronization failure.

The synchronization policy must distinguish:

| Policy | Expected behaviour |
|---|---|
| `no` | No explicit synchronization before acknowledgement. Data may remain in the kernel page cache after process termination but may be lost after a kernel crash or power loss. |
| `everysec` | Synchronization is attempted periodically. Recent acknowledged writes may be lost after a kernel crash or power loss. One second is a target, not a guaranteed upper bound. |
| `always` | Synchronize before acknowledging each mutation. Durability still depends on filesystem and storage hardware correctly honouring synchronization and flush requests. |

The project must not claim that `write()` alone guarantees durable storage.

Tests must cover:

- Normal append and replay.
- Process termination and restart.
- Incomplete final records.
- Corruption in the middle of the log.
- Partial writes.
- Interrupted writes.
- Write failures.
- Synchronization failures.
- Background synchronization failures.
- Recovery behaviour after an interrupted operation.

`SIGKILL` tests process termination. It does not simulate a kernel crash or power loss. Those scenarios must be described separately, and any simulation must be labelled as such.

See `docs/index.md` M16 for the full deliverable list, exit criteria, and the durability contract table.

### 8.17 M17 — Attack, optimize, and document

- Document the threat model.
- Preserve reproducible test cases.
- Report security findings.
- Document reproduction steps.
- Record fixes and regression tests.
- Measure performance before and after optimization.
- Explain measurement conditions.
- Document residual risk.
- Do not claim that an untested attack scenario has been mitigated.

## 9. Continuous integration

CI is divided into separate validation responsibilities.

### 9.1 Documentation workflow — `documentation.yml`

Checks:

- Markdown lint.
- Vale.
- Internal links.
- External links where practical.
- Document structure.
- Required documentation files.
- Repository documentation conventions.

### 9.2 Laboratory workflow — `laboratory.yml`

Checks:

- Shell syntax.
- Manifest format.
- Configuration validation.
- Build scripts.
- Laboratory tests.
- Exercise structure.
- Available tool versions.

### 9.3 Version monitoring

A scheduled workflow reports newer stable upstream releases.

It must:

- Compare the manifest with official upstream release information.
- Report available updates.
- Avoid modifying the manifest automatically.
- Exclude development and prerelease versions.
- Preserve the recorded version-check date until a reviewed update is accepted.

### 9.4 CI constraints

- Do not assume KVM availability.
- Do not assume privileged container access.
- Do not require secrets for ordinary laboratory checks.
- Use minimum permissions.
- Keep secrets out of logs.
- Report unavailable tests explicitly.
- Distinguish passed, failed, skipped, and unsupported checks.
- Never report skipped tests as passed.

## 10. Implementation milestones

Each milestone must be validated before starting the next.

| Milestone | Deliverable | Completion criteria |
|---|---|---|
| 1. Foundation | Layout, manifest, Makefile | Manifest parses and configuration validates |
| 2. Doctor | `doctor.sh` | All statuses tested; host remains unchanged |
| 3. Bootstrap | `bootstrap.sh` and commands | Safe to repeat; invalid arguments rejected |
| 4. Container | `Containerfile` | Pinned userspace dependencies build and pass checks |
| 5. QEMU | VM scripts | Kernel boots with TCG; KVM tested when available |
| 6. Template | First laboratory exercises | Build, tests, and assessment criteria work |
| 7a. Modules | M01–M03 laboratories | Stage 1 labs build and pass; unsupported checks documented |
| 7b. Modules | M04–M07 laboratories | Stage 2 labs build and pass; unsupported checks documented |
| 7c. Modules | M08–M11 laboratories | Stage 3 labs build and pass; unsupported checks documented |
| 7d. Modules | M12–M15 laboratories | Stage 4 labs build and pass; unsupported checks documented |
| 7e. Modules | M16–M17 laboratories | Capstone scaffolding and tests pass |
| 8. CI | Workflows and tests | Checks run; skips and failures are explicit |

Milestones 7a–7e are validated at each stage gate. A stage's labs are created before that stage begins, per the index's rule — labs are not pre-created for stages the learner has not started.

### 10.1 Milestone validation rules

A milestone is complete only when:

- Its deliverables exist.
- Its documented requirements are implemented.
- Relevant tests pass.
- Failure cases are tested.
- Documentation matches actual behaviour.
- Known limitations are recorded.
- The next milestone has a clear starting point.

A partially implemented milestone must remain incomplete.

## 11. Updating a version

Version updates are reviewed changes.

Follow this process:

1. Check the official upstream release source.
2. Confirm that the release is stable.
3. Review breaking changes and compatibility requirements.
4. Verify the release artifact and its integrity.
5. Update the manifest and version-check date.
6. Run affected laboratory checks.
7. Run the complete compatibility checks where necessary.
8. Update relevant documentation.
9. Submit the change for review.

Do not update a version solely because a newer release exists.

A version update must preserve the programme's stable-toolchain policy and must not introduce nightly, development, preview, or experimental dependencies.

## 12. References

- Rust target support
- Limine bootloader
- Limine boot protocol
- QEMU downloads
- liburing
- AFL++ releases and licensing
- Valgrind releases
- strace
