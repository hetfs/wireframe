# Wireframe Laboratory Specification

**Status:** Design specification
**Platform:** Linux only
**Primary architecture:** x86-64
**Version baseline checked:** 2026-12-30

## 1. Scope

This document defines the laboratory tools, execution environments, version requirements, safety constraints, and validation procedures for the Wireframe programme.

The curriculum in [`index.md`](index.md) defines learning objectives, module order, stage gates, deliverables, and assessment requirements. This document defines the technical environment intended to support those objectives.

The laboratory must provide:

- Reproducible development environments.
- Explicit and verifiable tool versions.
- Safe, repeatable setup procedures.
- Native, container, and virtual-machine execution options.
- Automated checks for supported capabilities.
- Clear reporting of unsupported and skipped tests.
- Evidence that laboratory exercises behave as documented.

The laboratory must not silently modify the host system or install software during normal startup.

This document describes the intended design. A documented tool, directory, command, workflow, or capability must not be treated as implemented until its implementation and tests exist.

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

"Latest stable" means the latest stable upstream release verified on the recorded check date. It does not mean laboratory startup should automatically install the newest release.

A scheduled CI job may report newer releases. Updating the manifest requires a reviewed change and compatibility testing.

### 2.2 Manifest: `tooling/versions.env`

The following values are the proposed version baseline. They are not proof that every version is available for the target platform or compatible with the complete laboratory.

```bash
VERSIONS_CHECKED=2026-12-30

CLANG_VERSION=23.1.8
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

Before implementation is considered complete:

- Verify every version against its official upstream release source.
- Verify that the release exists and is stable.
- Verify the release artifact for the target architecture.
- Verify checksums or signatures where available.
- Test the toolchain together in the supported environment.
- Record any unavailable platform or compatibility limitation.
- Update the check date only after completing the verification.

The manifest must not contain floating versions such as `latest`, version ranges, or unpinned Git branches.

A version that cannot be verified must not be presented as a validated requirement. Record the issue and resolve it before accepting the manifest as the laboratory baseline.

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

**AFL++ licensing**

AFL++ is licensed under AGPL-3.0-or-later. The Wireframe repository does not redistribute AFL++ binaries. Container and VM images should obtain it from an upstream package or verified source.

Any image that redistributes AFL++ must preserve the applicable license notices and comply with the license's requirements.

libFuzzer is the default M15 fuzzing tool. It is distributed with Clang under Apache-2.0 with LLVM exceptions. AFL++ is an optional stretch tool.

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

The intended repository structure is:

```text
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

The structure separates:

- Curriculum and laboratory documentation.
- Module exercises.
- Environment configuration.
- Virtual-machine infrastructure.
- Automated tests.
- CI validation.

This is a target layout, not a claim that every listed path already exists.

Do not introduce additional directories without a clear ownership or implementation requirement.

## 4. Laboratory exercise template

Each exercise follows a consistent structure.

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

The full exercise path is:

```text
labs/module-NN/exercise-NN/
```

Module cards may use `Mxx/README.md` as shorthand, but the exercise implementation must follow the directory structure defined above.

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
- Mount only directories required by an exercise.
- Do not expose unnecessary host devices.
- Do not expose host credentials or secrets.
- Pin the container image by digest.
- Keep host and container configuration separate.
- Do not assume container isolation provides a separate kernel.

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

TCG is the required execution path. KVM is an optional performance enhancement.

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

Any exercise requiring elevated privileges must explain:

1. Why the privilege is necessary.
2. Which operation requires it.
3. What system state may change.
4. How to inspect the change.
5. How to restore the previous state, where restoration is possible.

## 6. Laboratory tooling commands

The root Makefile is intended to expose these commands:

| Command | Behaviour |
|---|---|
| `make doctor` | Checks tool versions and host capabilities without modifying the system |
| `make bootstrap` | Validates configuration and creates required laboratory directories; installs nothing |
| `make check` | Runs all available laboratory checks |
| `make check MODULE=03` | Runs checks for one module and rejects invalid module identifiers |

These commands must not be considered available until the Makefile and corresponding scripts are implemented and tested.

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

The doctor command must be read-only. It must not install tools, update packages, change permissions, or modify host configuration.

### 6.2 Exit codes

The laboratory commands use consistent exit-code semantics:

| Exit code | Meaning |
|---|---|
| `0` | All required checks passed |
| `1` | A required check failed |
| `2` | Invalid usage or configuration |
| `3` | One or more checks were skipped or unsupported; required checks passed |

A skipped test is not a passing test.

If a check cannot run because of missing permissions, unsupported hardware, or unavailable kernel functionality, report it as skipped or unsupported with a reason.

Do not convert skipped tests into successful results.

CI treats exit codes `0` and `3` as green-with-warning, and `1` and `2` as red.

A workflow must preserve the distinction between a successful test run and a run with incomplete coverage.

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

See [`index.md`](index.md) M12 for the full deliverable list and exit criteria.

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
- Review the licenses of fuzzing tools before redistribution.

**Fuzzer choice.** libFuzzer is the default because it ships with Clang under Apache-2.0-with-LLVM-exceptions — no additional license, no extra install, and it matches the pinned compiler. AFL++ is the stretch option; the AGPL licensing note in §2.3 explains why the default avoids it.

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
| `always` | Synchronize before acknowledging each mutation. Durability still depends on filesystem and storage hardware correctly honoring synchronization and flush requests. |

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

See [`index.md`](index.md) M16 for the full deliverable list, exit criteria, and the durability contract table.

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

Milestones 7a–7e are validated at each stage gate. A stage's labs are created before that stage begins, per the curriculum's rule — labs are not pre-created for stages the learner has not started.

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

### Boot and kernel

- [Limine bootloader](https://github.com/limine-bootloader/limine) — pinned release and protocol bindings
- [Limine boot protocol](https://github.com/limine-bootloader/limine/blob/trunk/PROTOCOL.md) — handoff specification
- [Rust platform support](https://doc.rust-lang.org/rustc/platform-support.html) — includes the `x86_64-unknown-none` target
- [QEMU downloads](https://www.qemu.org/download/) — pinned emulator source
- [Linux kernel](https://kernel.org/) — for M10 `io_uring`, M11 `perf`/eBPF, M16 durability behavior

### Tools

- [Clang / LLVM releases](https://releases.llvm.org/)
- [GCC releases](https://gcc.gnu.org/releases.html)
- [Rust releases](https://releases.rs/)
- [Zig downloads](https://ziglang.org/download/)
- [liburing](https://github.com/axboe/liburing)
- [GDB](https://sourceware.org/gdb/)
- [Valgrind releases](https://valgrind.org/downloads/)
- [strace](https://strace.io/)
- [bpftrace releases](https://github.com/bpftrace/bpftrace/releases)
- [AFL++ releases and licensing](https://github.com/AFLplusplus/AFLplusplus)
- [CMake downloads](https://cmake.org/download/)
- [Ninja releases](https://github.com/ninja-build/ninja/releases)

### Standards and documentation

- [eBPF](https://ebpf.io/) — kernel-side observability and policy
- [Writing an OS in Rust](https://os.phil-opp.com/) — supplementary reading for M12; not the build specification
- [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/) — documentation license

### Repository

- [Curriculum (`index.md`)](index.md)
- [README](../README.md)
- [Contributing](../CONTRIBUTING.md)
- [MIT License (`LICENSE`)](../LICENSE) — software and code
- [CC BY 4.0 (`LICENSE-docs`)](../LICENSE-docs) — written documentation and educational content
