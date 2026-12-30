# Wireframe Laboratory Specification

**Status:** Design specification; tooling is not yet implemented
**Platform:** Linux only, x86-64 primary
**Versions checked:** 2026-12-30

## 1. Scope

This document defines laboratory tools, environments, safety, validation and milestones.

The [curriculum](index.md) controls objectives, module order, dependencies, gates, deliverables and assessment. It takes precedence over this document.

A listed file, command or capability is not implemented until it exists and its tests pass.

## 2. Version policy

### 2.1 Release rule

Use only the latest stable upstream release of every tool and dependency.

- No older releases, including lagging distribution packages.
- No nightly, development, preview or release-candidate builds.
- No unstable features or `RUSTC_BOOTSTRAP`.
- No floating versions, ranges or unpinned branches.
- Verify downloads with upstream checksums or signatures.
- Laboratory startup never installs or upgrades tools.
- A newer stable release makes the manifest stale. Update and retest before starting the next module.
- If the latest release fails a required exercise, report it unsupported. Do not downgrade.

### 2.2 Manifest: `tooling/versions.env`

```bash
VERSIONS_CHECKED=2026-12-30
BASELINE_STATUS=UNTESTED

CLANG_VERSION=23.1.8      # includes libFuzzer and sanitizers
GCC_VERSION=16.2.0
BINUTILS_VERSION=2.47
MAKE_VERSION=4.4.1
CMAKE_VERSION=4.5.2
NINJA_VERSION=1.13.2
RUST_VERSION=1.101.0
ZIG_VERSION=0.17.1
QEMU_VERSION=11.2.0
LIMINE_VERSION=12.12.0
LIMINE_CRATE_VERSION=0.6.5
LIBURING_VERSION=2.16
GDB_VERSION=18.1
VALGRIND_VERSION=3.28.1
STRACE_VERSION=7.4
BPFTRACE_VERSION=0.27.1
AFLPP_VERSION=5.03c
SHELLCHECK_VERSION=0.12.0
VALE_VERSION=3.33.1
MARKDOWNLINT_CLI2_VERSION=0.25.0
```

### 2.3 Other dependencies

| Dependency | Rule |
|---|---|
| Rust crates | Latest stable; locked in `Cargo.lock` |
| Container base image | Latest stable; pinned by digest |
| CI actions | Latest stable; pinned by full commit SHA |
| Guest kernel | Latest stable; exact version recorded |
| `perf` | Matches the running kernel |

Verify and pin any other dependency before first use.

### 2.4 Licensing

- libFuzzer, the default fuzzer, is distributed with Clang under Apache-2.0 with LLVM exceptions.
- AFL++ is optional and licensed under AGPL-3.0-or-later. This repository does not redistribute its binaries.
- Images that redistribute any tool must meet its license terms. Review licenses before distribution.

### 2.5 Acceptance

Set `BASELINE_STATUS=TESTED` only after these pass:

- downloads are verified;
- C, C++, Rust and Zig builds work;
- QEMU boots and the debugger attaches;
- sanitizer and memory tools run;
- `io_uring`, eBPF and `perf` are checked against the kernel;
- container and, when enabled, CI builds reproduce.

Record failures and limitations.

### 2.6 Unresolved

- [ ] Node.js release line and version for markdownlint.
- [ ] ISO or disk image tool for Limine.
- [ ] BIOS or UEFI boot; pin firmware if UEFI.
- [ ] Limine crate on stable Rust: confirm with a prototype.
- [ ] Flame graph tool: choose one with a pinnable stable release.

## 3. Repository layout

Target layout:

```text
wireframe/
├── .github/workflows/        # deferred, see section 9
├── docs/
│   ├── index.md
│   └── laboratory.md
├── labs/
│   └── module-NN/
│       ├── README.md
│       └── exercise-NN/
├── tooling/
│   ├── versions.env
│   ├── doctor.sh
│   ├── bootstrap.sh
│   ├── check.sh
│   ├── container/Containerfile
│   └── vm/                   # build.sh, run.sh, README.md
├── tests/
│   ├── tooling/
│   └── infrastructure/
├── Makefile
├── README.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
```

## 4. Exercise standard

```text
labs/module-01/exercise-01/
├── README.md
├── Makefile
├── src/
├── include/
├── tests/
├── expected/
└── scripts/
```

The module README summarizes and links exercises. Each exercise README states:

- module, objectives, prerequisites and concepts;
- tools and versions;
- build, run and test steps;
- expected results and assessment criteria;
- failure cases and troubleshooting.

Tests cover success and failure. Scripts validate input, return meaningful exit codes, are safe to repeat where applicable and change nothing unrelated.

A successful compile alone does not complete an exercise.

## 5. Execution environments

| Environment | Use | Limit |
|---|---|---|
| Native | Kernel, debugging and performance work | Depends on host kernel, hardware and permissions |
| Container | Repeatable userspace builds | Shares the host kernel |
| QEMU | Kernel and boot work | TCG required; KVM optional |

### 5.1 Native

Report kernel version, permissions and missing capabilities.

### 5.2 Containers

- Not privileged by default.
- Mount only what the exercise needs.
- Expose no unnecessary devices, credentials or secrets.
- Pin the image by digest.

### 5.3 QEMU

- TCG validation is required; a KVM pass does not replace it.
- Provide serial output.
- Validate files and arguments.
- Do not modify host boot configuration.

### 5.4 Host safety

These need explicit approval:

- changing kernel parameters, including `perf_event_paranoid` and `io_uring_disabled`;
- changing security policy or loading kernel modules;
- changing CPU frequency or power settings;
- writing to `drop_caches`;
- mounting or modifying filesystems, or changing the bootloader.

For any elevated operation, state why it is needed, what changes, how to inspect it and how to restore it. Never elevate merely to simplify a test.

## 6. Commands

| Command | Behavior |
|---|---|
| `make doctor` | Checks versions and capabilities; read-only |
| `make bootstrap` | Validates and creates directories; installs nothing |
| `make check` | Runs all checks |
| `make check MODULE=03` | Runs one module; rejects invalid values |

### 6.1 Doctor statuses

| Status | Meaning |
|---|---|
| `OK` | Verified |
| `MISSING` | Not available |
| `MISMATCH` | Version differs from the manifest |
| `UNSUPPORTED` | Host cannot provide it |
| `WARNING` | Available with a limitation |

Each non-OK result shows the item, detected state, requirement, reason and remedy. Version parsing is tool-specific.

### 6.2 Exit codes

| Code | Meaning |
|---|---|
| `0` | All checks passed |
| `1` | A required check failed |
| `2` | Invalid usage or configuration |
| `3` | Required checks passed; others skipped or unsupported |

Codes `1` and `2` take precedence over `3`.

These codes apply to the scripts in `tooling/`. `make` does not preserve them, so automation calls the scripts directly, for example `tooling/check.sh`.

## 7. Module environments

| Module | Focus | Environment |
|---|---|---|
| M01 | Toolchain and build pipeline | Native or container |
| M02 | C++ memory and ownership | Native or container |
| M03 | Debugging and sanitizers | Native |
| M04 | Files and syscalls | Native |
| M05 | Processes and signals | Native |
| M06 | Virtual memory | Native |
| M07 | Threads and atomics | Native |
| M08 | Sockets and TCP | Native or container |
| M09 | `epoll` event loops | Native or container |
| M10 | `io_uring` | Native |
| M11 | Observability | Native |
| M12 | Rust `no_std` | QEMU |
| M13 | Rust async and FFI | Native or container |
| M14 | Zig | Native or container |
| M15 | Hardening and fuzzing | Native |
| M16 | Key-value server | Native or container |
| M17 | Attack, optimize, document | Native or container |

## 8. Module constraints

| Module | Constraints |
|---|---|
| M01 | Document startup code and linking for freestanding builds; verify outputs and record compiler and linker versions |
| M02 | Use the curriculum's C++ standard; test ownership and lifetime failures with sanitizers |
| M03 | Build sanitizers separately; run Valgrind on uninstrumented binaries; keep reproducible inputs |
| M04 | Handle partial I/O and `EINTR`; document descriptor ownership |
| M05 | Reap children; keep signal handlers async-signal-safe; test interruption |
| M07 | Document shared state and memory ordering; a passing run does not prove race freedom |
| M08 | Test timeouts and disconnects; one `send()` is not one message |
| M09 | Test partial I/O, closure and shutdown; avoid busy loops |
| M10 | Check `io_uring` features at runtime; handle completion errors |
| M11 | Check tracing permissions; separate tool failure from application failure |
| M13 | No Miri or nightly sanitizers; document FFI ownership, pointers, lengths, errors, threads and panics |
| M14 | Use `addTranslateC`, not `@cImport`; test against the pinned Zig |
| M15 | No `cargo-fuzz` if it requires nightly; keep inputs, corpus, limits, findings and regression tests |
| M17 | Keep a threat model, reproductions, fixes, measurements and residual risk |

### 8.1 M06: page cache experiments

1. Use a disk-backed filesystem, not tmpfs.
2. `fsync` the file, then unmap it.
3. Request eviction with `posix_fadvise(..., POSIX_FADV_DONTNEED)`; it is advisory.
4. Verify the effect and record cache conditions.

Writing `3` to `/proc/sys/vm/drop_caches` affects the whole system. It needs approval and is never automated.

### 8.2 M12: boot path

| Component | Decision |
|---|---|
| Bootloader and protocol | Limine |
| Language | Stable Rust |
| Target | `x86_64-unknown-none` |
| Image | ELF |
| Diagnostics | Serial console |

- Implement the entry point and panic handler.
- Document the handoff, linker script and memory layout.
- No custom target JSON or `build-std`.
- Validated only when it boots under QEMU TCG. Test KVM separately.

References: [Rust target](https://doc.rust-lang.org/rustc/platform-support/x86_64-unknown-none.html), [Limine](https://github.com/limine-bootloader/limine), [Limine protocol](https://github.com/limine-bootloader/limine-protocol/blob/trunk/PROTOCOL.md).

The Writing an OS in Rust tutorial is supplementary reading, not the build specification.

### 8.3 M16: persistence

The server implements a RESP subset. Do not describe it as fully Redis-compatible.

- Define the log record format.
- Write each complete record before acknowledging it; handle partial writes and `EINTR`.
- In `always` mode, also `fsync` successfully before acknowledging.
- Sync the parent directory after creating the log.
- Discard an incomplete final record; reject mid-log corruption.
- Report write and synchronous `fsync` errors to clients.
- Stop accepting writes after an unrecoverable append or `fsync` failure.

| Policy | Process killed, kernel running | Kernel crash or power loss |
|---|---|---|
| `no` | Acknowledged data normally survives in the page cache | Unsynced data may be lost |
| `everysec` | Acknowledged data normally survives in the page cache | Recent data may be lost; one second is a target, not a bound |
| `always` | Acknowledged data survives | Survives only if filesystem and storage honor flushes |

Test replay, restart, truncated and corrupt logs, partial and interrupted writes, and write and `fsync` failures.

`SIGKILL` tests process death only. Label simulated crashes as simulations; they do not prove physical durability.

## 9. Continuous integration (deferred)

Add CI when laboratory work needs it.

| Workflow | Checks |
|---|---|
| `documentation.yml` | Markdown lint, Vale, links, required files |
| `laboratory.yml` | Shell syntax, manifest, configuration, builds, tests |
| Scheduled | Reports newer stable releases; changes nothing |

- Use minimum permissions; require no secrets and no privileged containers.
- Do not assume KVM.
- Capture script exit codes. Map `3` to success with a visible warning; keep `1` and `2` as failures.
- Report passed, failed, skipped and unsupported separately. Never count skipped as passed.

## 10. Milestones

Validate each milestone before starting the next.

| Milestone | Deliverable | Done when |
|---|---|---|
| 1. Foundation | Layout, manifest, `Makefile` | Manifest parses |
| 2. Doctor | `doctor.sh` | Statuses tested; host unchanged |
| 3. Bootstrap | `bootstrap.sh`, commands | Safe to repeat; bad arguments rejected |
| 4. Container | `Containerfile` | Pinned tools build and pass |
| 5. QEMU | VM scripts | TCG boot passes; KVM tested if available |
| 6. Template | Exercise template | Build, test and assessment work |
| 7a | M01–M03 labs | Pass before and at Stage 1 gate |
| 7b | M04–M07 labs | Pass before and at Stage 2 gate |
| 7c | M08–M11 labs | Pass before and at Stage 3 gate |
| 7d | M12–M15 labs | Pass before and at Stage 4 gate |
| 7e | M16–M17 labs | Pass at the final gate |
| 8. CI (deferred) | Workflows and tests | Failures and skips are explicit |

Create a stage's labs only when that stage is about to begin.

A milestone is done when it is implemented, success and failure tests pass, documentation matches behavior and limitations are recorded. No required test may be skipped silently.

## 11. Change control

Record each significant change with the component, reason, evidence, compatibility effect, tests and limitations.

Laboratory changes must not alter curriculum order, objectives, dependencies or assessment.
