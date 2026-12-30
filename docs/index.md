# Wireframe

A 17-module Linux systems development programme from HETFS, covering C++, Linux internals, Rust and Zig.

**Workload:** 51 weeks at 10–15 hours per week. Week counts are estimates, not deadlines.

[Scope](#scope) · [Rules](#rules) · [Prerequisites](#prerequisites) · [Environment](#environment) · [Dashboard](#dashboard) · [Stage 1](#stage-1-meet-the-machine) · [Stage 2](#stage-2-talk-to-the-kernel) · [Stage 3](#stage-3-scale-without-dying) · [Stage 4](#stage-4-rust-zig-and-safety) · [Stage 5](#stage-5-capstone) · [Logs](#logs)

## Scope

The learner will design, implement, debug, profile and harden Linux software, ending with a measured, persistent network service.

Out of scope: distribution administration, orchestration, HPC, GPU and Python. Wireframe is not a certification or exam-preparation course.

**Unresolved: programme mapping.** Wireframe is maintained separately. Before integrating it with the Systems Engineering Programme, choose one and record it in the change log:

- [ ] **Parallel:** run both without changing either curriculum.
- [ ] **Remap:** move M08–M10 to the networking block and M12–M15 to the languages block; drop the rest from the integrated programme.
- [ ] **Drop:** do not integrate; record the reason.

## Rules

- A module is **Done** only when every deliverable and exit criterion is verified.
- Complete a stage gate before starting the next stage.
- Record waivers, swaps and scope changes in the change log.
- Track status, dates and hours only in the dashboard.
- Use only the latest stable release of every tool and dependency, pinned to an exact version.
- When a newer stable release appears, update and retest before starting the next module.
- No nightly, development, preview or release-candidate builds, and no unstable features.
- If the latest release fails an exercise, mark it unsupported. Do not downgrade.
- Do not weaken an assessment requirement to complete a module.
- Record skipped and unsupported tests with reasons. A skipped test is not a pass.

## Prerequisites

- [ ] C++: multi-file programs, references, templates, classes, `std::vector`, `std::string`
- [ ] Linux: shell, package management, `man`, `grep`, `find`, `ps`, `journalctl`, `systemctl`
- [ ] Git basics
- [ ] How source becomes object files and executables

For gaps, use a C++ course, an LFCS-level Linux course or CS:APP Chapter 1.

## Environment

The [laboratory specification](laboratory.md) defines versions, execution environments, permissions and checks.

| Decision | Choice |
|---|---|
| Platform | Linux; x86-64 primary |
| C++ | C++20, a deliberate language-standard choice |
| Compilers | Clang primary; GCC compatibility check |
| Rust and Zig | Latest stable releases |
| Privileges | Least required; document, approve and restore changes |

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

M12 takes 3 weeks if Rustlings is complete (total: 49). The M11 stretch adds about a week; other stretches are not estimated.

| Gate | Date | Decision (proceed, repeat, waiver) |
|---|---|---|
| Stage 1 | | |
| Stage 2 | | |
| Stage 3 | | |
| Stage 4 | | |
| Final | | |

---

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
- [ ] Documented startup code, linker setup and runtime assumptions
- [ ] `labs/module-01/README.md` with annotated binary inspection

**Exit criteria**

- [ ] Explain the path from `.cpp` to running process
- [ ] Identify own function in disassembly
- [ ] Explain link-time and runtime addresses
- [ ] Explain the binary's ELF sections

**Resources:** CS:APP Ch. 7; `man 5 elf`, `man ld`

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
- [ ] `labs/module-02/README.md` tracing object lifetimes

**Exit criteria**

- [ ] Predict destructor order
- [ ] Explain moved-from state
- [ ] Write a correct Rule-of-0 class

**Resources:** Effective Modern C++; cppreference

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
- [ ] `labs/module-03/README.md` with tool, message and root cause for each bug

**Exit criteria**

- [ ] Find a reproducible segfault's cause in under 10 minutes
- [ ] Explain what ASan does at compile time and runtime
- [ ] Explain what UBSan can miss
- [ ] Explain why sanitizers need separate builds

**Resources:** GDB manual; Clang sanitizer docs; Valgrind manual

### Stage 1 gate

- [ ] M01–M03 are Done
- [ ] First-five-minutes debugging checklist is written

---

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
- [ ] `labs/module-04/README.md` comparing `strace -c` results

**Exit criteria**

- [ ] Predict a simple program's main syscalls
- [ ] Explain FD inheritance across `fork` and `exec`
- [ ] Explain short reads

**Resources:** TLPI Ch. 4–5; OSTEP Ch. 39; `man 2 syscall`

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

**Resources:** TLPI Ch. 20–22, 24–27, 34, 44; `man 3 tcsetpgrp`

### M06: Virtual memory and page faults

**Goal:** reason about address spaces.

**Topics**

- [ ] Page tables, TLBs and address layout
- [ ] `/proc/<pid>/maps` and `smaps`
- [ ] `mmap`, `MAP_SHARED`, `MAP_PRIVATE`, `mprotect`
- [ ] Demand paging, copy-on-write, minor and major faults
- [ ] `getrusage`, `mlock` and page cache eviction

Follow the eviction procedure in [laboratory.md](laboratory.md).

**Deliverables**

- [ ] `MAP_SHARED` write, evict, remap and read program that reports faults
- [ ] `read`/`write` versus `mmap` timings with cache conditions stated
- [ ] Guard page that causes `SIGSEGV`
- [ ] `labs/module-06/README.md` with an annotated memory map and results

**Exit criteria**

- [ ] Explain why touching one byte does not commit a whole allocation
- [ ] Explain minor and major faults
- [ ] Explain copy-on-write
- [ ] Explain the effect of cache state and readahead

**Resources:** OSTEP Ch. 13–22; CS:APP Ch. 9; `man 2 mmap`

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
- [ ] `labs/module-07/README.md` justifying each memory order

**Stretch:** multi-producer, multi-consumer queue with matching tests.

**Exit criteria**

- [ ] Justify every memory order
- [ ] Explain why a data race is undefined behavior
- [ ] Explain condition variable predicates
- [ ] Explain what a second producer breaks

**Resources:** C++ Concurrency in Action Ch. 1–5; OSTEP Ch. 25–31; `man 2 futex`

### Stage 2 gate

- [ ] M04–M07 are Done
- [ ] Explain how a syscall differs from a function call

---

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
- [ ] `labs/module-08/README.md` explaining message boundaries

**Exit criteria**

- [ ] Explain why one `write()` is not one `read()`
- [ ] Handle partial writes without a helper library
- [ ] Explain `TIME_WAIT` and `SO_REUSEADDR`

**Resources:** Beej's Guide; TLPI Ch. 56–61; `man 7 tcp`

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
- [ ] `labs/module-09/README.md` with a state diagram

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
- [ ] `labs/module-10/README.md` with request lifecycle and fixed-buffer results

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
- [ ] `labs/module-11/README.md` with three hotspots and one attempted fix
- [ ] Personal `perf` cheat sheet

**Stretch:** answer one workload question with `bpftrace`.

**Exit criteria**

- [ ] Answer "where is the time going?" with data
- [ ] Explain how inlining affects profiles
- [ ] Explain what `perf_event_paranoid` controls
- [ ] Choose between `perf`, tracing and instrumentation

**Resources:** Systems Performance Ch. 4–5, 13; FlameGraph scripts

### Stage 3 gate

- [ ] M08–M11 are Done
- [ ] Benchmarks run from a script
- [ ] Compare blocking, `epoll` and io_uring designs

---

## Stage 4: Rust, Zig and safety

### M12: Rust ownership and `no_std`

**Goal:** apply Rust ownership to a freestanding kernel.

**Boot path:** Limine, stable Rust, `x86_64-unknown-none`, an ELF image and QEMU. TCG is required; KVM is optional. The path is **unvalidated** until a prototype boots. No custom target JSON, `build-std`, nightly or `RUSTC_BOOTSTRAP`.

**Topics**

- [ ] Ownership, borrowing and lifetimes
- [ ] `Result`, `Option`, traits and `Drop`
- [ ] `core`, `alloc` and `std`
- [ ] Panic handlers and global allocators
- [ ] `unsafe` and soundness
- [ ] Limine-to-kernel handoff

**Deliverables**

- [ ] `no_std` kernel that boots through Limine and prints to serial
- [ ] Panic handler that prints and halts
- [ ] Documented handoff and entry path
- [ ] `labs/module-12/README.md` covering replaced `std` facilities and allocator strategy

**Exit criteria**

- [ ] Explain why this kernel cannot use `std`
- [ ] Justify one `unsafe` block
- [ ] Explain when `Drop` does not run
- [ ] Explain the path to the kernel entry point

**Resources:** The Rust Programming Language; Rustlings; Limine protocol docs; os.phil-opp.com first four posts (reading only)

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
- [ ] `labs/module-13/README.md` with the ownership contract for each export
- [ ] Soundness argument for one `unsafe` block

**Exit criteria**

- [ ] Explain why a wrapper is sound
- [ ] Explain who frees returned memory
- [ ] Explain why `Pin` exists

**Resources:** The Rustonomicon; bindgen and cxx docs; Tokio tutorial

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
- [ ] `labs/module-14/README.md` justifying each allocation site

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
- [ ] libFuzzer (default) or AFL++ (stretch)
- [ ] Crash triage and regression tests

**Deliverables**

- [ ] Fuzz target for the M08 parser
- [ ] One bug found, minimized and fixed
- [ ] Regression test
- [ ] `labs/module-15/README.md` with trigger, root cause and fix

If no real bug appears, seed one and label it as seeded.

**Exit criteria**

- [ ] Explain how a memory bug can lead to code execution
- [ ] Explain coverage-guided fuzzing
- [ ] Explain the limits of hardening

**Resources:** libFuzzer and AFL++ docs; kernel seccomp filter docs

### Stage 4 gate

- [ ] M12–M15 are Done
- [ ] Justify Rust, Zig or C++ for a given component

---

## Stage 5: Capstone

### M16: Build the kv-server

**Goal:** build a persistent network key-value server implementing a RESP subset.

**Requirements**

- [ ] `SET`, `GET`, `DEL` (one key) and `EXPIRE`
- [ ] Incremental parser
- [ ] `epoll`; io_uring only if the M10 stretch is complete
- [ ] Append-only log with replay
- [ ] Absolute expiry times, with lazy and active removal
- [ ] 1,000 concurrent connections
- [ ] Configuration and logging
- [ ] `SIGHUP` reload and `SIGTERM` graceful shutdown

**Optional:** `sd_notify` readiness with a `Type=notify` unit.

#### Record format

All integers are little-endian.

| Field | Bytes | Definition |
|---|---|---|
| Magic | 4 | ASCII `WFRM` |
| Version | 1 | `0x01` |
| Type | 1 | `0x01` SET, `0x02` DEL, `0x03` EXPIRE |
| Reserved | 2 | Zero |
| Sequence | 8 | Strictly increasing `u64` |
| Payload length | 4 | `u32`, payload only |
| Payload | Variable | See below |
| CRC-32C | 4 | Header and payload |

| Type | Payload |
|---|---|
| SET | key length (`u32`), key, value (remaining bytes); clears expiry |
| DEL | key length (`u32`), key |
| EXPIRE | key length (`u32`), key, expiry in Unix milliseconds (`u64`) |

- Maximum payload: 16 MiB. Maximum record: 16 MiB + 24 bytes.
- CRC-32C: Castagnoli, reflected polynomial `0x82F63B78`, initial value and final XOR `0xFFFFFFFF`.
- Test vector: ASCII `123456789` gives `0xE3069283`.
- Validate the length before allocating or reading the payload.

#### Recovery

- If the file ends inside the final record, discard it and truncate to the last valid record before appending.
- Any other invalid field, checksum, length or sequence is corruption. Stop and report it; do not skip.
- Known limit: a corrupted length can look like a truncated tail, because the header has no separate checksum. Document this.

#### Durability

- Write the complete record before acknowledging; handle partial writes and `EINTR`.
- Sync the parent directory after creating the log.
- Report write and synchronous `fsync` errors to the client.
- Stop accepting writes after an unrecoverable append or `fsync` failure.

| fsync setting | Process killed, kernel running | Kernel crash or power loss |
|---|---|---|
| `no` | Acknowledged writes normally survive | Unsynced data may be lost |
| `everysec` | Acknowledged writes normally survive | Recent data may be lost; one second is a target |
| `always` (fsync before acknowledging) | Acknowledged writes survive | Survive only if filesystem and storage honor flushes |

`SIGKILL` does not test power-loss durability.

**Deliverables**

- [ ] Working server
- [ ] Serialization, replay and CRC vector tests
- [ ] Tests for oversized payloads, invalid fields, truncated tail and mid-log corruption
- [ ] Tests for write and `fsync` failures
- [ ] Throughput, p99 latency and memory benchmarks
- [ ] `labs/module-16/README.md` with architecture, decisions, fsync semantics, tested failures and gaps

**Exit criteria**

- [ ] Server recovers after `SIGKILL`
- [ ] Event loop and threading choices are supported by measurements
- [ ] Explain process-crash versus power-loss durability
- [ ] Explain behavior after an unrecoverable persistence error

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

---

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
