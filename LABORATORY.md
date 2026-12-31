# Wireframe Laboratory Specification

Defines the tools, environments, safety rules and validation for Wireframe laboratories.

**Status:** Design specification; tooling is not implemented
**Platform:** Linux, x86-64 primary
**Versions checked:** 2026-12-30

## Authority

- [`module-00/index.md`](module-00/index.md) controls foundation requirements.
- [`module-00/assessment.md`](module-00/assessment.md) controls foundation pass criteria and project acceptance tests.
- [`COURSE.md`](COURSE.md) controls core objectives, order, dependencies, deliverables, gates and assessment.

This specification cannot override any of them. A file, command or capability is implemented only when it exists and its tests pass.

## Version policy

- Pin every tool and dependency to the latest stable upstream release.
- Do not use nightly, development, preview or release-candidate builds, unstable features or `RUSTC_BOOTSTRAP`.
- Do not use floating versions, ranges or unpinned branches.
- Verify downloads with upstream checksums or signatures.
- Laboratory startup never installs or upgrades tools.
- A newer release makes the manifest stale. Update and retest affected exercises before the next module.
- If a release fails an exercise, record the incompatibility and mark the capability unsupported. Do not silently downgrade.
- Record the exact versions used for every validated build and test.

### Manifest

Proposed content for `tooling/versions.env`:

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
LLDB_VERSION=23.1.8       # standard debugger
GDB_VERSION=18.1          # accepted alternative
VALGRIND_VERSION=3.28.1
STRACE_VERSION=7.4
BPFTRACE_VERSION=0.27.1
AFLPP_VERSION=5.03c
SHELLCHECK_VERSION=0.12.0
VALE_VERSION=3.33.1
MARKDOWNLINT_CLI2_VERSION=0.25.0
```

### Other dependencies

| Dependency | Pin |
| --- | --- |
| Rust crates | `Cargo.toml` and `Cargo.lock` |
| Container base image | Digest |
| CI actions | Full commit SHA |
| Guest kernel | Exact stable version |
| `perf` | Version compatible with the running kernel |

### Licensing

libFuzzer ships with Clang (Apache-2.0 with LLVM exceptions). AFL++ is optional (AGPL-3.0-or-later), and its binaries are not redistributed. Review licences before distributing binaries or images.

### Acceptance

Set `BASELINE_STATUS=TESTED` only when:

- [ ] Downloads are verified.
- [ ] C++23 builds pass with Clang and the GCC compatibility check.
- [ ] Module 00 builds and tests pass with CMake and Ninja.
- [ ] Rust and Zig builds pass.
- [ ] QEMU boots the M12 image under TCG, and LLDB attaches successfully (GDB is the accepted alternative).
- [ ] Sanitizers and memory-analysis tools run.
- [ ] `io_uring`, eBPF and `perf` are checked against the running kernel.
- [ ] Container builds reproduce expected results.

Record failures, limitations and the test environment. A version check alone is not acceptance.

## Repository layout

Target layout; not all paths exist yet.

```text
wireframe/
├── .github/workflows/        # Deferred
├── module-00/
│   ├── index.md
│   └── assessment.md
├── labs/module-NN/
│   ├── README.md
│   └── exercise-NN/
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
├── README.md
├── COURSE.md
├── LABORATORY.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
```

## Exercise standard

```text
exercise-NN/
├── README.md
├── CMakeLists.txt or Makefile
├── src/
├── include/
├── tests/
├── expected/
└── scripts/
```

- Module 00 uses CMake with Ninja. Other exercises state their build system.
- Each README states objectives, prerequisites, tool versions, build and test steps, expected results, assessment criteria and troubleshooting.
- Tests cover success and failure.
- Scripts validate input, return meaningful exit codes, are safe to repeat where applicable and change nothing unrelated.
- A successful compile or passing script does not by itself establish competence.
- Never commit unseen assessment variants or solutions to a public repository.

## Execution environments

| Environment | Use | Limit |
| --- | --- | --- |
| Native | Kernel, debugging, performance | Host kernel, hardware and permissions |
| Container | Repeatable userspace builds | Shares host kernel |
| QEMU | Kernel and boot work | TCG required, KVM optional |

- Native: report kernel version, permissions and missing capabilities.
- Containers: unprivileged by default, minimum mounts and devices, no unnecessary secrets.
- QEMU: serial diagnostics, validated inputs, recorded version and mode, no host boot changes.

### Host safety

Explicit approval is required to change kernel parameters (such as `perf_event_paranoid`), security policy, kernel modules, CPU or power settings, caches, filesystems or boot configuration.

For each elevated operation, document the reason, the state changed, how to inspect and restore it, and the risk if restoration fails. Never elevate privileges only to simplify a test.

## Commands

Planned interfaces:

| Command | Behaviour |
| --- | --- |
| `make doctor` | Read-only version and capability checks |
| `make bootstrap` | Validate configuration and create directories; install nothing |
| `make check` | Run all applicable checks |
| `make check MODULE=03` | Run one module (`00`–`17`); reject other values |

Automation that needs exit codes calls the scripts directly, because `make` does not preserve them:

```bash
tooling/check.sh
MODULE=03 tooling/check.sh
```

### Results

| Status | Meaning |
| --- | --- |
| `OK` | Verified |
| `MISSING` | Tool or capability unavailable |
| `MISMATCH` | Version differs from the manifest |
| `UNSUPPORTED` | Host cannot provide it |
| `WARNING` | Available with a documented limitation |

Non-OK results state the item, detected and expected state, reason and remedy. Parse versions per tool.

| Exit code | Meaning |
| --- | --- |
| `0` | All required checks passed |
| `1` | A required check failed |
| `2` | Invalid usage or configuration |
| `3` | Required checks passed; others skipped or unsupported |

Codes `1` and `2` take precedence over `3`.

## Module environments and constraints

C++ work uses C++23, with Clang primary and GCC for compatibility. LLDB is the standard debugger; GDB is an accepted alternative.

| Module | Environment | Constraints |
| --- | --- | --- |
| M00 | Native | Observe real processes and permissions; use CMake and Ninja; use LLDB as the standard debugger or GDB as an accepted alternative |
| M01 | Native or container | Document freestanding C++ startup and linking; record compiler and linker versions |
| M02 | Native or container | Test ownership and lifetime failures with sanitizers |
| M03 | Native | Separate sanitizer builds; Valgrind on uninstrumented binaries; reproducible inputs |
| M04 | Native | Handle partial I/O and `EINTR`; document descriptor ownership |
| M05 | Native | Reap children; async-signal-safe handlers; test interruption |
| M06 | Native | Follow the page-cache rules below |
| M07 | Native | Document shared state and memory ordering; passing does not prove race freedom |
| M08 | Native or container | Test timeouts and disconnects; one `send()` is not one message |
| M09 | Native or container | Test partial I/O, closure and shutdown; no busy loops |
| M10 | Native | Check features at runtime; handle completion errors and limits |
| M11 | Native | Check tracing permissions; separate tool from application failures |
| M12 | QEMU | Follow the boot rules below |
| M13 | Native or container | No Miri or nightly sanitizers; document FFI ownership, lengths, errors, threads and panics |
| M14 | Native or container | Use `addTranslateC`, not `@cImport` |
| M15 | Native | No nightly-only `cargo-fuzz`; retain corpus, limits, findings and regression tests |
| M16 | Native or container | Follow the persistence rules below |
| M17 | Native or container | Keep threat model, reproductions, fixes, measurements and residual risk |

### M06: page cache

1. Create the test file on a disk-backed filesystem, not tmpfs.
2. Call `fsync`, then unmap.
3. Request eviction with `posix_fadvise(..., POSIX_FADV_DONTNEED)`.
4. Verify where possible; the request is advisory.
5. Record filesystem, file size, cache conditions and limitations.

Writing to `/proc/sys/vm/drop_caches` affects the whole system. It needs approval and is never automated.

### M12: boot path

Stable Rust, `x86_64-unknown-none`, Limine, ELF image and serial console.

- Implement the entry point and panic handler.
- Document the handoff, linker script and memory layout.
- No custom target JSON or `build-std`.
- Validate under TCG; test KVM separately.

References: [Rust target](https://doc.rust-lang.org/rustc/platform-support/x86_64-unknown-none.html), [Limine](https://github.com/limine-bootloader/limine), [protocol](https://github.com/limine-bootloader/limine-protocol/blob/trunk/PROTOCOL.md).

### M16: persistence

The server implements a RESP subset, not full Redis compatibility.

- Document the append-only log record format.
- Write each complete record before acknowledging; handle partial writes and `EINTR`.
- In `always` mode, complete `fsync` before acknowledging.
- Sync the parent directory after creating the log.
- On recovery, discard an incomplete final record and reject mid-log corruption.
- Report write and synchronous `fsync` errors; stop accepting writes after unrecoverable failures.

| Policy | Process killed | Kernel crash or power loss |
| --- | --- | --- |
| `no` | Data normally survives in page cache | Unsynced data may be lost |
| `everysec` | Data normally survives in page cache | Recent data may be lost; one second is a target, not a bound |
| `always` | Acknowledged data survives | Depends on filesystem and storage honouring flushes |

Test replay, truncated and corrupt records, invalid fields, partial and interrupted writes, write and `fsync` failures, and recovery. `SIGKILL` does not simulate power loss. Label simulated crashes as simulations.

## Continuous integration (deferred)

| Workflow | Checks |
| --- | --- |
| `documentation.yml` | Markdown lint, Vale, links, required files |
| `laboratory.yml` | Shell syntax, manifest, builds, tests |
| Scheduled | Report newer releases; change nothing |

Use minimum permissions, no secrets for ordinary checks, no privileged containers and no KVM assumption. Exit code `3` passes with a warning; `1` and `2` fail. Skipped checks are never reported as passed.

## Milestones

| Milestone | Deliverable | Completion criteria |
| --- | --- | --- |
| 1 | Layout, manifest, `Makefile` | Manifest parses; required paths exist |
| 2 | `doctor.sh` | Statuses tested; host unchanged |
| 3 | `bootstrap.sh`, commands | Repeatable; invalid arguments rejected |
| 4 | `Containerfile` | Pinned tools pass checks |
| 5 | VM scripts | TCG boot passes |
| 6 | Exercise template | Build, test and assessment steps work |
| 7.0 | Module 00 laboratories | CMake and Ninja checks pass |
| 7a–7e | M01–M03, M04–M07, M08–M11, M12–M15, M16–M17 | Checks pass before and at each gate |
| 8 (deferred) | CI workflows | Failures and skips are explicit |

Validate each milestone before the next. Create stage laboratories only when the stage is about to begin. Milestone completion does not mark a curriculum module Done.

## Change control

Record the component, module, reason, evidence, compatibility impact, test results and limitations. Curriculum changes go through the curriculum's change process.

## Unresolved

- [ ] Node.js version for markdownlint.
- [ ] ISO or disk-image tool for Limine.
- [ ] BIOS or UEFI; pin firmware if UEFI.
- [ ] Limine crate compatibility with stable Rust.
- [ ] M12 boot-path prototype.
- [ ] Flame graph tool and stable release.
