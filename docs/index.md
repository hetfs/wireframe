# wireframe

**Bare metal to the wire.** A 17-module Linux developer programme in C++, the kernel, Rust, and Zig.

**Rule:** a module is `Done` only when every deliverable and exit criterion is checked. Reading is not completion.

**Estimates:** 10–15 hrs/week. Week counts are relative weights, not deadlines.

---

## Contents

- [Positioning](#positioning)
- [Rules](#rules)
- [Scope](#scope)
- [Prerequisites](#prerequisites)
- [Environment](#environment)
- [Toolchain rationale](#toolchain-rationale)
- [Dashboard](#dashboard)
- [Stage 1 — Meet the machine](#stage-1--meet-the-machine)
- [Stage 2 — Talk to the kernel](#stage-2--talk-to-the-kernel)
- [Stage 3 — Scale without dying](#stage-3--scale-without-dying)
- [Stage 4 — Rust, Zig, and safety](#stage-4--rust-zig-and-safety)
- [Stage 5 — Capstone](#stage-5--capstone)
- [Linux developer pathway](#linux-developer-pathway)
- [Logs](#logs)

---

## Positioning

Wireframe is an official Linux developer programme. It prepares the reader to work as a Linux systems developer — the engineer who reads `man 7`, writes against the kernel ABI, ships C++/Rust/Zig services on Linux hosts, profiles with `perf`, and can defend a durability contract.

The programme is **Linux-native throughout**:

- The kernel is the reference implementation for every module from M04 onward.
- All tools used (`strace`, `perf`, `io_uring`, `epoll`, `procfs`, `sysfs`, `seccomp`, `cgroups` concepts) are Linux-only.
- Standard references are the Linux kernel's own documentation, `man-pages`, and TLPI — not generic POSIX literature.
- The capstone is a Linux service, measured on Linux, hardened against Linux attack surface.

It is **not** a distribution administration track — no `systemd` unit authoring, no package management, no `firewalld`. Those are assumed as everyday fluency, not taught here.

---

## Rules

- A module is **Done** only when every deliverable and exit criterion is checked.
- Week counts are estimates, not deadlines.
- Finish a stage's gate before starting the next stage.
- Record every waiver or swap in the change log.
- Track status, dates, and hours **only in the dashboard**.

---

## Scope

This is a separate track from the Systems Engineering Programme. It has no HPC, GPU, or Python work and does not start from existing projects.

**Programme mapping — choose one:**

- [ ] **Parallel:** run it alongside the programme for C++ and systems depth.
- [ ] **Remap:** move M08–M10 to the networking block and M12–M15 to the languages block; drop the rest.
- [ ] **Drop:** do not run it, and record why in the change log.

**Linux developer competency alignment** — the programme targets the skill set covered by:

- **Linux Foundation Certified SysAdmin (LFCS)** — the administration floor; assumed, not taught
- **Linux Foundation Certified Engineer (LFCE)** — services, networking, security depth
- **Linux Kernel Development** (Linux Foundation LFD103 / LFD420) — M04–M07, M12
- **Linux Foundation Certified Cloud Native / Kubernetes** — out of scope, adjacent

The mapping is a competency reference, not an exam prep track. Where the programme touches cert domains, it goes deeper than the cert; where it does not (distribution operations, orchestration), it says so and moves on.

---

## Prerequisites

- [ ] **C++:** multi-file programs, references, templates, classes, `std::vector`, `std::string`
- [ ] **Linux:** shell, package manager, git basics
- [ ] **Linux fluency:** comfortable with `man`, `grep`, `find`, `ps`, `journalctl`, `systemctl`
- [ ] **Build model:** how source becomes an object file and an executable

For gaps, take a C++ course, an LFCS-level Linux course, or a command-line tutorial. *CS:APP* Ch. 1 covers the build model.

---

## Environment

Baseline for all 17 modules. Confirm exact versions as you reach each module — the numbers below are the tested floor, not a promise.

| Component | Baseline |
|---|---|
| OS | **Fedora 40+** or **Debian 12+** or **Ubuntu 24.04 LTS** (x86-64); AArch64 optional |
| Kernel | **6.8+** recommended; **5.6+** minimum for M10 `io_uring` |
| Compiler | **Clang 16+ (primary)**, GCC 13+ (fallback), C++20 |
| Rust | stable 1.76+ and nightly (M12 custom target requires nightly) |
| Zig | pinned per M14 in `build.zig.zon` |
| QEMU | 8+ |
| GDB, Valgrind, strace | distro defaults |
| liburing | distro package or built from source for M10 |
| AFL++ or libFuzzer | Clang's libFuzzer; AFL++ from package or source |
| `perf` | distro `linux-tools-$(uname -r)` or `perf` package |
| bpftrace | distro package (M11 stretch) |

**Distribution support:** The programme is written against distribution-agnostic Linux. Instructions that name a package (`liburing-dev`, `valgrind`, `linux-tools-generic`) give one distribution's name; readers on another distribution should translate to their package manager. **Do not file "package name differs on my distro" as a bug** — file it if the *underlying capability* is missing.

**Privileges:**
- `root` or `CAP_SYS_ADMIN` for `/proc/sys/vm/drop_caches` (M06)
- `perf_event_paranoid` lowered to `<= 1` (or `-1`) for `perf` (M11)
- `CAP_BPF` + `CAP_PERFMON` (or `root`) for eBPF (M11 stretch)
- `strace` and `valgrind` run unprivileged

**Execution:**
- **Stages 1–2:** containers work; any Linux is fine
- **Stages 3–5:** VM or bare-metal host — `epoll`, `io_uring`, `perf`, QEMU, and eBPF do not behave correctly under most container runtimes (containers share the kernel; the kernel is the subject of the programme)
- **M12:** QEMU with KVM acceleration if available; the tutorial boots a bare-metal kernel image, not a container

---

## Toolchain rationale

**Clang is the primary C++ compiler.** The reasons are specific to the programme's shape, not a general preference:

- **Sanitizer coverage.** M03 and M15 are built on ASan, UBSan, and TSan. Clang has the most complete sanitizer suite — MemorySanitizer and DataFlowSanitizer are Clang-only, and Clang is the reference implementation for the sanitizer runtime. When the checklist says "run all four configurations," Clang is where they behave as documented.
- **Tooling.** `clang-tidy`, `clang-format`, and the static analyzer are part of the Clang ecosystem. M01 and M03 use them; M17's documentation and hardening work benefits from them.
- **Kernel parity.** As of February 2026 the Linux kernel documents GCC and Clang as equally supported compilers. Clang has been usable for kernel builds since 4.4; Android has mandated it since 5.10. Nothing in M12 or the `rust-for-linux` stretch requires GCC.

**GCC stays installed as a fallback** for two reasons:

- **M12 kernel work** — if a specific kernel version hits a Clang build issue, GCC is the escape hatch, and the kernel docs explicitly support both.
- **ABI sanity** — GCC and Clang should agree on the x86-64 SysV ABI for ordinary C++ code, but running both in CI catches the rare codegen difference before it becomes a debugging session.

**Rust and Zig are unaffected.** `rustc` and `zig cc` are their own toolchains; the Clang recommendation is scoped to the C++ modules.

**One known caveat — io_uring kernel codegen.** There are Linux kernel patches discussing Clang generating narrower stores on `io_uring`'s `req->flags`, causing store-to-load forwarding stalls in some workloads. This is a kernel-internal codegen issue, not a user-space `liburing` issue; it does not affect M10's file-copier deliverable. It is a reminder that no compiler is universally better — Clang is better *for this programme*, not for every workload.

**Setup:** build M01–M11 and M15–M17 with Clang by default; wire a second GCC build configuration into your Makefile/CMake so both run in CI. See M01's `Makefile` deliverable — "dynamic, static, and freestanding builds" now implies three Clang builds plus a GCC cross-check.

---

## Dashboard — canonical status tracker

Status: ☐ Not started · ◐ In progress · ⛔ Blocked · ☑ Done

| ID | Module | Stage | Weeks | Needs | Status | Started | Done | Hours |
|---|---|---|---|---|---|---|---|---|
| M01 | Toolchain and build pipeline | 1 | 2 | — | ☐ | | | |
| M02 | Memory and ownership in C++ | 1 | 3 | — | ☐ | | | |
| M03 | Debugging and sanitizers | 1 | 3 | — | ☐ | | | |
| M04 | Files, FDs, and syscalls | 2 | 3 | — | ☐ | | | |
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

**Totals:** 51 weeks required. M12 short option (Rustlings done): 49. M11 eBPF stretch: +1.

**Update this table only.** Module cards carry no status, dates, or hours.

---

## Stage 1 — Meet the machine

### M01 — Toolchain and build pipeline

**Goal:** compile, link, and inspect binaries.

**Topics**

- [ ] Separate compilation and essential compiler flags
- [ ] Static and dynamic linking
- [ ] `nm`, `objdump`, `readelf`, `ldd`
- [ ] Make and CMake basics
- [ ] Linker scripts, sections, and entry points
- [ ] Target triples, sysroots, and cross-compilation
- [ ] Reading compiler-generated assembly
- [ ] **ELF format basics:** sections, segments, `.text`/`.data`/`.bss`, symbol tables

**Deliverable**

- [ ] C++ program with at least three translation units
- [ ] Dynamic, static, and freestanding builds from one Makefile
- [ ] **Both Clang and GCC build configurations** — Clang primary, GCC fallback (see [Toolchain rationale](#toolchain-rationale))
- [ ] `M01/README.md` with annotated binary inspection output

**Exit criteria**

- [ ] Explain the path from `.cpp` to a running process
- [ ] Identify my own function in disassembly
- [ ] Explain link-time and runtime addresses
- [ ] Describe what ELF sections my binary contains and why

**Resources:** *CS:APP* Ch. 7; `man 5 elf`; `man ld`, `man readelf`, `man objdump`

**Notes / blockers:**
**Retro:**

---

### M02 — Memory and ownership in C++

**Goal:** manage resources without leaks or dangling references.

**Topics**

- [ ] Stack, heap, pointers, references, and object lifetime
- [ ] RAII and the Rule of 0/3/5
- [ ] Move semantics
- [ ] `unique_ptr`, `shared_ptr`, `weak_ptr`
- [ ] Arena allocation and placement new
- [ ] Error codes, exceptions, and `noexcept`

**Deliverable**

- [ ] Move-only RAII `Buffer` class
- [ ] Bump-pointer arena allocator
- [ ] Tests for moves, leaks, and destructor order
- [ ] `M02/README.md` tracing the lifetimes of 2–3 objects

**Exit criteria**

- [ ] Predict destructor order
- [ ] Explain the state of a moved-from object
- [ ] Write a correct Rule-of-0 class

**Resources:** *Effective Modern C++*; cppreference on RAII, moves, and object lifetime

**Notes / blockers:**
**Retro:**

---

### M03 — Debugging and sanitizers

**Goal:** find bugs with tools.

**Topics**

- [ ] gdb breakpoints, watchpoints, backtraces, and memory inspection
- [ ] Core dumps and `coredumpctl`
- [ ] AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer
- [ ] Valgrind memcheck
- [ ] Minimizing a crash

**Deliverable**

- [ ] Program with use-after-free, out-of-bounds write, signed overflow, and data race bugs
- [ ] `run_sanitizers.sh` running ASan, UBSan, TSan, and Valgrind builds — Clang builds by default (see [Toolchain rationale](#toolchain-rationale))
- [ ] `M03/README.md` with the tool, message, and root cause for each bug
- [ ] One crash diagnosed from a core dump

**Exit criteria**

- [ ] Find a segfault's root cause in under 10 minutes
- [ ] Explain what ASan does at compile time and runtime
- [ ] Explain what UBSan can miss

**Resources:** GDB manual; Clang sanitizer docs; Valgrind manual; `man 1 coredumpctl`

**Notes / blockers:**
**Retro:**

---

### Stage 1 gate

- [ ] M01 is Done
- [ ] M02 is Done
- [ ] M03 is Done
- [ ] "First five minutes" debugging checklist is written

**Gate date:** ________ **Decision:** ☐ Proceed ☐ Repeat one module ☐ Waiver (log below)

---

## Stage 2 — Talk to the kernel

### M04 — Files, FDs, and syscalls

**Goal:** understand the boundary between user space and the kernel.

**Topics**

- [ ] User mode, kernel mode, and the syscall ABI
- [ ] File descriptors: `open`, `read`, `write`, `lseek`, `stat`, `dup`, `fcntl`
- [ ] stdio buffering compared with raw syscalls
- [ ] `strace`
- [ ] FD inheritance and `FD_CLOEXEC`
- [ ] `errno`, partial I/O, and `EINTR`
- [ ] **Linux syscall table:** `syscall(2)`, architecture-specific entry points

**Deliverable**

- [ ] `cat` clone with multiple files, `-n`, and stdin support
- [ ] Raw syscall and stdio versions
- [ ] Error handling covering every syscall
- [ ] `M04/README.md` comparing `strace -c` results

**Exit criteria**

- [ ] Predict the main syscalls of a simple program
- [ ] Explain FD inheritance across `fork` and `exec`
- [ ] Explain why `read()` can return fewer bytes than requested

**Resources:** *TLPI* Ch. 4–5; *OSTEP* Ch. 39; `man 2 syscall`, `man 2 read`, `man 7 signal`

**Notes / blockers:**
**Retro:**

---

### M05 — Processes, signals, and job control

**Goal:** control processes as a shell does.

**Topics**

- [ ] `fork`, `exec`, `waitpid`, and pipes
- [ ] Zombies and orphans
- [ ] Sessions, process groups, `setpgid`, `tcsetpgrp`
- [ ] `SIGINT`, `SIGTSTP`, `SIGCONT`, `SIGTTIN`, `SIGTTOU`, `SIGHUP`
- [ ] `sigaction`, signal masks, and async-signal safety
- [ ] `exit` compared with `_exit`
- [ ] **Linux process interfaces:** `/proc/<pid>/*`, `prctl(2)`, `clone(2)`

**Deliverable**

- [ ] Shell with pipelines, background jobs, `cd`, and `jobs`
- [ ] Foreground control that keeps `Ctrl-C` and `Ctrl-Z` away from the shell
- [ ] Reaping loop with no zombies under stress

**Exit criteria**

- [ ] Explain how zombies arise and are reaped
- [ ] Explain terminal handoff, including why the shell ignores `SIGTTOU`
- [ ] Explain why `printf` is unsafe in a signal handler
- [ ] Explain and control what happens to jobs when the shell exits

**Resources:** *TLPI* Ch. 20–22, 24–27, 34, 44; `man 3 tcsetpgrp`, `man 2 prctl`, `man 2 clone`

**Notes / blockers:**
**Retro:**

---

### M06 — Virtual memory and page faults

**Goal:** reason about address spaces.

**Topics**

- [ ] Page tables, TLB, and address space layout
- [ ] `/proc/<pid>/maps` and `smaps`
- [ ] `mmap`, `MAP_SHARED`, `MAP_PRIVATE`, `mprotect`
- [ ] Demand paging, copy-on-write, minor and major faults
- [ ] `getrusage` and `mlock`
- [ ] Page cache eviction

**Cache eviction procedure** (use a disk-backed filesystem, not tmpfs)

1. `fsync` the file, because eviction does not discard dirty pages.
2. `munmap` it.
3. Call `posix_fadvise(..., POSIX_FADV_DONTNEED)`. As a system-wide alternative, run `sync`, then write `3` to `/proc/sys/vm/drop_caches` as root.
4. Map it again and measure.

**Deliverable**

- [ ] Program that writes through a `MAP_SHARED` mapping, evicts, remaps, reads, and reports fault counts
- [ ] `read`/`write` versus `mmap` comparison from a cold cache, including elapsed time
- [ ] Guard page that turns an overflow into `SIGSEGV`
- [ ] `M06/README.md` with an annotated memory map and results

**Exit criteria**

- [ ] Explain why touching one byte of a large allocation is cheap
- [ ] Explain minor and major faults
- [ ] Explain copy-on-write for `fork()` and `MAP_PRIVATE`
- [ ] Explain how cache state and readahead affect fault counts

**Resources:** *OSTEP* Ch. 13–22; *CS:APP* Ch. 9; `man 2 mmap`, `man 2 posix_fadvise`, `man 5 proc`

**Notes / blockers:**
**Retro:**

---

### M07 — Threads and atomics

**Goal:** write correct concurrent code.

**Topics**

- [ ] Threads, mutexes, and condition variables
- [ ] Atomics and compare-exchange
- [ ] Relaxed, acquire/release, and sequentially consistent ordering
- [ ] Happens-before, data races, and race conditions
- [ ] False sharing and futexes
- [ ] **Linux threading:** `clone(2)`, `futex(2)`, `sched_setaffinity(2)`, `pthread_setaffinity_np`

**Deliverable**

- [ ] Lock-free single-producer, single-consumer (SPSC) ring buffer
- [ ] One-producer, one-consumer stress test with checksums
- [ ] TSan-clean repeated test runs
- [ ] `M07/README.md` justifying each memory order

**Stretch:** an MPMC queue, tested with multiple producers and consumers.

**Exit criteria**

- [ ] Justify every memory order
- [ ] Explain why a data race is undefined behavior
- [ ] Explain condition variable predicates
- [ ] Explain what a second producer would break

**Resources:** *C++ Concurrency in Action* Ch. 1–5; *OSTEP* Ch. 25–31; `man 2 futex`, `man 2 clone`

**Notes / blockers:**
**Retro:**

---

### Stage 2 gate

- [ ] M04 is Done
- [ ] M05 is Done
- [ ] M06 is Done
- [ ] M07 is Done
- [ ] I can explain how a syscall differs from a function call

**Gate date:** ________ **Decision:** ☐ Proceed ☐ Repeat one module ☐ Waiver

---

## Stage 3 — Scale without dying

### M08 — Sockets and TCP

**Goal:** handle partial I/O, timeouts, and resets.

**Topics**

- [ ] Socket API and byte order
- [ ] TCP lifecycle, `TIME_WAIT`, `SO_REUSEADDR`
- [ ] Message framing and partial reads and writes
- [ ] Non-blocking I/O and `TCP_NODELAY`
- [ ] Timeouts, `SIGPIPE`, resets, and DNS failures
- [ ] **Linux networking:** `ss(8)`, `ip(8)`, `/proc/net/*`, `tcp(7)` internals

**Deliverable**

- [ ] Length-prefixed echo server and client
- [ ] Graceful shutdown on `SIGINT`
- [ ] Random-input harness that causes no crashes
- [ ] `M08/README.md` explaining TCP message boundaries

**Exit criteria**

- [ ] Explain why one `write()` is not one `read()`
- [ ] Handle partial writes without a helper library
- [ ] Explain `TIME_WAIT` and `SO_REUSEADDR`

**Resources:** *Beej's Guide to Network Programming*; *TLPI* Ch. 56–61; `man 7 tcp`, `man 8 ss`

**Notes / blockers:**
**Retro:**

---

### M09 — Event loops with epoll

**Goal:** serve many connections from one thread.

**Topics**

- [ ] `select`, `poll`, and `epoll`
- [ ] Level-triggered and edge-triggered events
- [ ] Per-connection state machines, timers, and deferred close
- [ ] Backpressure
- [ ] FD limits (`ulimit -n`)
- [ ] Load generation and p50/p99 latency
- [ ] **Kernel-side concepts:** readiness vs. blocking, `EPOLLET` semantics, `eventfd`, `signalfd`

**Deliverable**

- [ ] Echo server holding at least 1,000 concurrent connections
- [ ] Edge-triggered drain bug reproduced and fixed
- [ ] Custom load generator and results at 10, 100, and 1,000 connections
- [ ] `M09/README.md` with a state diagram

**Exit criteria**

- [ ] Explain the drain bug
- [ ] Explain how to stop slow clients harming others
- [ ] Choose and defend a trigger mode

**Resources:** `man 7 epoll`, `man 2 eventfd`, `man 2 signalfd`; "The C10K Problem"; libuv source

**Notes / blockers:**
**Retro:**

---

### M10 — io_uring

**Goal:** use completion-based I/O.

**Topics**

- [ ] Submission and completion queues
- [ ] liburing and linked operations
- [ ] Registered files and fixed buffers
- [ ] Completion errors and full queues
- [ ] When io_uring beats `read`/`write` or suits better than `epoll`
- [ ] **Kernel prerequisites:** kernel 5.6+ for basic ops, 6.x for network/registered-ring features; `io_uring_disabled` sysctl

**Deliverable**

- [ ] liburing file copier
- [ ] Repeatable benchmark against `read`/`write`
- [ ] `M10/README.md` covering the request lifecycle and fixed-buffer results

**Stretch:** an io_uring TCP echo server. It is required before using io_uring in M16.

**Exit criteria**

- [ ] Explain the request lifecycle and queue-full behavior
- [ ] Explain why io_uring can be slower for small workloads
- [ ] Explain the benefits and costs of registration

**Resources:** liburing docs; "Efficient IO with io_uring"; `man 7 io_uring`, kernel docs `Documentation/io_uring/`

**Notes / blockers:**
**Retro:**

---

### M11 — Observability

**Goal:** show where time goes.

**Topics**

- [ ] `perf stat`, `record`, and `report`
- [ ] Call graphs, symbols, and inlined functions
- [ ] Flame graphs
- [ ] `/proc`, `/sys`, and the USE method
- [ ] **Linux observability stack:** `perf_event_paranoid`, `perf` vs. `ftrace` vs. `bpftrace`

**Deliverable**

- [ ] Flame graphs from three load runs of the M09 server
- [ ] `M11/README.md` with three hotspots and one attempted fix
- [ ] Personal `perf` cheat sheet

**Stretch:** answer one workload question with a bpftrace script.

**Exit criteria**

- [ ] Answer "where is the time going?" with data
- [ ] Explain how inlining affects profiles
- [ ] Choose between `perf`, tracing, and instrumentation

**Resources:** *Systems Performance* Ch. 4–5, 13; FlameGraph scripts; kernel docs `Documentation/trace/`

**Notes / blockers:**
**Retro:**

---

### Stage 3 gate

- [ ] M08 is Done
- [ ] M09 is Done
- [ ] M10 is Done
- [ ] M11 is Done
- [ ] Benchmarks run from a script
- [ ] I can compare blocking, `epoll`, and io_uring designs

**Gate date:** ________ **Decision:** ☐ Proceed ☐ Repeat one module ☐ Waiver

---

## Stage 4 — Rust, Zig, and safety

### M12 — Rust ownership and `no_std`

**Goal:** apply Rust's ownership model to a kernel.

**Topics**

- [ ] Ownership, borrowing, and lifetimes
- [ ] `Result`, `Option`, traits, and `Drop`
- [ ] `core`, `alloc`, and `std`
- [ ] Panic handlers and global allocators
- [ ] `unsafe` and soundness
- [ ] QEMU boot flow
- [ ] Custom target JSON and nightly toolchain, pinned to match the tutorial
- [ ] **Linux kernel context:** `no_std` kernel modules vs. freestanding kernels, `rust-for-linux` conventions

**Deliverable**

- [ ] `no_std` binary that boots in QEMU and prints
- [ ] Panic handler that prints and halts
- [ ] `M12/README.md` listing what replaced `std` facilities

**Stretch:** contribute a trivial patch to `rust-for-linux` or a related upstream Linux kernel tree, following the kernel's `Documentation/process/submitting-patches.rst`.

**Exit criteria**

- [ ] Explain why this kernel cannot use `std`
- [ ] Justify one `unsafe` block
- [ ] Explain when `Drop` can fail to do its job
- [ ] Explain the boot path to `_start`

**Resources:** *The Rust Programming Language*; Rustlings; os.phil-opp.com (first four posts); kernel docs `Documentation/rust/`

**Notes / blockers:**
**Retro:**

---

### M13 — Rust async and FFI

**Goal:** interoperate with C++ and reason about async code.

**Topics**

- [ ] C ABI, `#[repr(C)]`, `#[unsafe(no_mangle)]`
- [ ] `bindgen`, `cbindgen`, `cxx`
- [ ] Ownership across FFI
- [ ] `Send`, `Sync`, `Future`, `Pin`
- [ ] Executors, Clippy, and Miri

**Deliverable**

- [ ] Rust library called from C++
- [ ] Async echo server with graceful shutdown
- [ ] `M13/README.md` with the ownership contract for each export
- [ ] Written soundness argument for one `unsafe` block

**Exit criteria**

- [ ] Explain why an unsafe wrapper is sound
- [ ] Explain who frees memory returned across FFI
- [ ] Explain why `Pin` exists

**Resources:** *The Rustonomicon*; bindgen and cxx docs; Tokio tutorial

**Notes / blockers:**
**Retro:**

---

### M14 — Zig

**Goal:** practice explicit allocation and compile-time programming.

**Topics**

- [ ] Optionals, error unions, `defer`, `errdefer`
- [ ] `comptime`
- [ ] Page, debug, arena, and fixed-buffer allocators
- [ ] `zig build`, `zig cc`, `zig test`
- [ ] C interop with `addTranslateC`
- [ ] Freestanding targets
- [ ] **Linux target:** `x86_64-linux-gnu`, `x86_64-linux-musl` cross-compilation, `zig cc` as a drop-in Linux C compiler

**Deliverable**

- [ ] One code path run with two allocators
- [ ] C library called from Zig through translated headers
- [ ] Pinned Zig version
- [ ] `M14/README.md` justifying every allocation site

**Stretch:** boot a minimal Zig kernel in QEMU.

**Exit criteria**

- [ ] Identify every allocation site
- [ ] Compare `comptime` with C++ templates
- [ ] Explain the costs and benefits of explicit control flow

**Resources:** Zig language reference and build system docs for the pinned version

**Notes / blockers:**
**Retro:**

---

### M15 — Hardening and fuzzing

**Goal:** attack your own parser.

**Topics**

- [ ] How memory errors become exploits
- [ ] ASLR, NX, canaries, PIE, RELRO, and hardening flags
- [ ] seccomp
- [ ] Coverage-guided fuzzing with libFuzzer or AFL++
- [ ] Crash triage and regression tests
- [ ] **Linux hardening mechanisms:** `seccomp-bpf`, `no_new_privs`, `landlock`, `readelf -lW` for PIE/RELRO verification

**Deliverable**

- [ ] Fuzz target for the M08 parser
- [ ] One bug found, minimized, and fixed
- [ ] Regression test
- [ ] `M15/README.md` with trigger, root cause, and fix

If no real bug appears, seed one and label it as seeded.

**Exit criteria**

- [ ] Explain how a memory bug can lead to code execution
- [ ] Explain coverage-guided fuzzing
- [ ] Explain the limits of hardening

**Resources:** libFuzzer docs; AFL++ docs; kernel docs `Documentation/userspace-api/seccomp_filter.rst`

**Notes / blockers:**
**Retro:**

---

### Stage 4 gate

- [ ] M12 is Done
- [ ] M13 is Done
- [ ] M14 is Done
- [ ] M15 is Done
- [ ] I can justify Rust, Zig, or C++ for a given component

**Gate date:** ________ **Decision:** ☐ Proceed ☐ Repeat one module ☐ Waiver

---

## Stage 5 — Capstone

### M16 — Build the kv-server

**Goal:** build a persistent Redis-style server.

**Requirements**

- [ ] `SET`, `GET`, `DEL`, `EXPIRE` over a RESP subset
- [ ] Incremental parser
- [ ] `epoll`; io_uring only if the M10 stretch is done
- [ ] Append-only log with replay and a configurable fsync setting
- [ ] Expiry stored as an absolute time, with lazy and active removal
- [ ] Graceful shutdown, configuration, and logging
- [ ] 1,000 concurrent connections
- [ ] **Runs as a Linux service:** `SIGHUP` reload and `SIGTERM` graceful stop are required; `sd_notify(3)` readiness + `Type=notify` unit is optional

**Durability contract**

Pass each mutating command to `write()` in full before acknowledging it.

| fsync setting | `kill -9` | Power loss or kernel crash |
|---|---|---|
| `no` | No acknowledged writes lost | Unflushed writes may be lost |
| `everysec` | No acknowledged writes lost | About one second may be lost, more if fsync stalls |
| `always` (fsync before acknowledging) | No acknowledged writes lost | Acknowledged writes survive if storage honors flushes |

- [ ] `fsync` the parent directory after creating the log
- [ ] Replay detects and discards a truncated final record
- [ ] Every `write()` return value is checked; partial writes loop; write errors surface to the client as errors, not silent drops

`kill -9` does not test power-loss safety.

**Deliverable**

- [ ] Working server and recovery test
- [ ] Benchmarks: throughput, p99 latency, memory use
- [ ] `M16/README.md` with architecture, decisions, fsync setting, tested failures, and known gaps

**Exit criteria**

- [ ] Recovers after `kill -9`
- [ ] Event loop and threading choices are supported by measurements
- [ ] I can distinguish process-crash and power-loss durability

**Resources:** Redis protocol and persistence docs; M08–M10 code

**Notes / blockers:**
**Retro:**

---

### M17 — Attack, optimize, document

**Goal:** break, measure, and improve the server.

**Topics**

- [ ] Fuzzing the RESP parser
- [ ] Connection churn, slow clients, oversized and malformed input
- [ ] Profiling under realistic load
- [ ] **Linux attack surface:** running the server under `seccomp` + `no_new_privs`, verifying with `scmp_sys_resolver`

**Deliverable**

- [ ] Security report: attack surface, findings, fixes, residual risk
- [ ] Hottest path optimized, with matching before and after benchmarks
- [ ] 3–5 page engineering report
- [ ] 10-minute talk, presented to someone or recorded

**Stretch:** sustain 10,000 concurrent connections.

**Exit criteria**

- [ ] Show a reproducible improvement
- [ ] Defend the architecture
- [ ] Name three things to change next time

**Resources:** M11 and M15 tooling; kernel docs `Documentation/userspace-api/seccomp_filter.rst`

**Notes / blockers:**
**Retro:**

---

### Final gate

- [ ] M16 is Done
- [ ] M17 is Done
- [ ] All 17 module retrospectives are written
- [ ] Three next steps are listed

**Completion date:** ________

---

## Linux developer pathway

Where to go after Wireframe, in roughly increasing depth:

| Destination | What it is | Relevant prior modules |
|---|---|---|
| **Linux Kernel Development (LFD420)** | Upstream kernel contribution | M04–M07, M12 |
| **rust-for-linux** | Rust in the upstream kernel | M12–M13 |
| **eBPF / BCC / libbpf** | Kernel-side observability and policy | M11, M15 |
| **io_uring upstream** | Completion I/O, filesystem integration | M10 |
| **systemd service development** | Journald, sd_notify, socket activation | M16 |
| **Kubernetes node runtime / containerd** | Container runtimes on Linux | M05, M07, M08 |
| **Linux Foundation Certified Engineer (LFCE)** | Formal cert; useful signal | Whole track |

The track is not a substitute for any of these. It is the foundation that makes each of them tractable.

---

## Logs

### Weekly notes

Copy into `logs/week-NN.md` (or keep in this section as a running list — your call, just pick one and stay with it).

```markdown
## Week NN (dates)

- Module:
- Done:
- Blocked by:
- Learned:
- Next action:
```

### Change log

Record every waiver, swap, or scope change here.

| Date | Module | Change | Reason | Consequence |
|---|---|---|---|---|
| | | | | |

### Allowed swaps

Check dependencies before swapping.

| Swap | Consequence |
|---|---|
| M10 → an eBPF deep dive | Redefine M10; M16 must use `epoll` |
| M12 → RISC-V | Needs a different target and boot guide |
| M13 → Embassy instead of Tokio | Server deliverable becomes a firmware task |
| M16 → a Linux character driver | Redefine M16 and M17; M12 stretch becomes the main kernel path |
