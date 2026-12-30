<!-- FILE: docs/laboratory.md -->
# Wireframe Laboratory Specification

**Status:** Design specification
**Platform:** Linux only
**Primary architecture:** x86-64
**Baseline review date:** 2026-12-30

## 1. Purpose and scope

This document defines the technical environment for the Wireframe programme, including its toolchain, execution environments, laboratory structure, safety requirements, validation procedures, and implementation milestones.

The [curriculum](index.md) is the authoritative source for:

- Programme scope and learning objectives.
- Module order and dependencies.
- Stage gates.
- Module deliverables.
- Assessment and exit criteria.

This specification defines how the technical laboratory will support those requirements. It must not duplicate or override curriculum requirements.

The laboratory is intended to provide:

- Reproducible development environments.
- Explicit, verified tool versions.
- Safe and repeatable setup procedures.
- Native Linux, container, and QEMU execution environments.
- Automated checks for tools and host capabilities.
- Clear reporting of passed, failed, skipped, and unsupported checks.
- Reproducible evidence that exercises behave as documented.

The laboratory must not silently modify the host system or install software during normal startup.

**Implementation status.** This document describes the intended design. A documented directory, command, tool, workflow, or capability must not be considered implemented until its implementation and relevant tests exist.

## 2. Version policy

### 2.1 Release requirements

The laboratory follows these rules:

- Use stable upstream releases.
- Do not use nightly, development, preview, release-candidate, or experimental releases.
- Do not use nightly-only language or tool features.
- Do not use `RUSTC_BOOTSTRAP`.
- Pin exact tool versions in the laboratory manifest.
- Do not automatically upgrade tools during laboratory startup.
- Do not silently substitute older distribution packages.
- Prefer official upstream binaries or verified source releases.
- Verify downloads using upstream checksums or signatures where available.
- Record architecture and platform requirements.
- Document tools that require specific kernel features or elevated permissions.
- Review version changes before updating the manifest.

The curriculum's version policy requires the latest stable release at programme start. For the laboratory, this means the latest stable upstream release verified for the selected platform and recorded in the accepted manifest.

It does not mean automatically installing the newest release whenever a command runs.

A scheduled CI job may report newer stable releases. It must not update the manifest automatically.

### 2.2 Version baseline

The repository does not yet contain a verified, tested laboratory version manifest.

The following date records the proposed baseline review. It does not certify that the tool versions have been checked or validated.

```bash
BASELINE_PROPOSED_ON=2026-12-30
BASELINE_STATUS=UNVERIFIED
```

Before accepting `tooling/versions.env` as the laboratory baseline:

1. Identify the official upstream project for each dependency.
2. Verify the latest stable release on the selected baseline date.
3. Verify that the release supports the target platform and architecture.
4. Verify the release artifact and its checksum or signature where available.
5. Test compatibility with the other pinned tools.
6. Record the exact version and upstream source.
7. Record any platform or kernel limitation.
8. Update the baseline status only after completing the verification.

Do not publish proposed version numbers as verified requirements.

The manifest must not contain:

- Floating versions such as `latest`.
- Version ranges in place of exact pins.
- Unpinned Git branches.
- Nightly or prerelease versions.
- Versions that have not passed the verification process.

A missing or unverified version is an outstanding implementation requirement, not permission to select an arbitrary version.

### 2.3 Dependency inventory

The following dependencies must be considered when building the manifest.

| Category | Dependencies | Version requirement | Provenance |
|---|---|---|---|
| C and C++ toolchains | Clang, GCC | Exact stable versions | Upstream release |
| Binary utilities | Binutils (`readelf`, `nm`, `objdump`, `ldd`) | Tracks the parent dependency | Bundled with Binutils |
| Compiler extras | `clang-tidy`, `clang-format`, static analyzer | Tracks the parent dependency | Bundled with Clang |
| Build system | Make, CMake, Ninja | Exact stable versions | Upstream release or distribution |
| Rust | Rust toolchain and required components | Exact stable version | Upstream release |
| Rust crates | Tokio, `bindgen`, `cbindgen`, `cxx` | Exact resolution in `Cargo.lock` | crates.io |
| Rust exercises | Rustlings | Exact stable version | Upstream release |
| Zig | Zig compiler | Exact stable version | Upstream release |
| Virtual machine | QEMU | Exact stable version | Upstream release |
| Linux asynchronous I/O | liburing | Exact stable version | Upstream release |
| Debugging | GDB | Exact stable version | Upstream release or distribution |
| Memory analysis | Valgrind | Exact stable version | Upstream release |
| System-call inspection | strace | Exact stable version | Upstream release |
| Observability | bpftrace, perf | Exact version and kernel compatibility | Upstream release or distribution |
| Profiling scripts | FlameGraph scripts | Exact commit hash | Upstream repository |
| Fuzzing | Clang libFuzzer; AFL++ optional | Exact stable version | Bundled with Clang; upstream for AFL++ |
| Shell validation | ShellCheck | Exact stable version | Upstream release or distribution |
| Documentation quality | Vale and Markdown linters | Exact stable versions | Upstream release or distribution |
| Container environment | Base image | Stable release pinned by digest | Distribution image |
| CI | GitHub Actions | Full commit SHA | Marketplace |
| Guest environment | Linux kernel | Exact stable release recorded | Upstream release |

Add any additional dependency to the manifest before using it in a required exercise.

Some tools ship as part of another dependency — `clang-tidy` and `clang-format` ship with Clang; `readelf`, `nm`, `objdump`, and `ldd` ship with Binutils. Record the parent dependency version and treat the tool's version as tracking it. Document any exercise where the exact tool version affects the outcome.

`perf` must match the running kernel. Kernel-dependent tools must check runtime support rather than assuming that the installed tool version guarantees the required kernel functionality.

### 2.4 Licensing

AFL++ is licensed under AGPL-3.0-or-later. The Wireframe repository does not redistribute AFL++ binaries.

Container and VM images should obtain AFL++ from an upstream package or verified source. Any image that redistributes it must preserve the applicable license notices and comply with the license requirements.

libFuzzer is the default M15 fuzzing tool. It is distributed with Clang under Apache-2.0 with LLVM exceptions. AFL++ is an optional stretch tool.

Review third-party licenses before redistributing tools, binaries, images, or other dependencies.

### 2.5 Compatibility validation

An upstream release existing does not prove that it works with the complete laboratory.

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

Document compatibility failures. Do not silently downgrade a dependency to make a check pass.

## 3. Repository structure

The following is the intended repository structure:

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
│   ├── module-01/
│   │   ├── README.md
│   │   └── exercise-01/
│   │       ├── README.md
│   │       ├── Makefile
│   │       ├── src/
│   │       ├── include/
│   │       ├── tests/
│   │       ├── expected/
│   │       └── scripts/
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

This is a target layout, not a claim that every listed path exists.

### 3.1 Directory ownership

| Path | Responsibility |
|---|---|
| `docs/` | Programme and laboratory documentation |
| `labs/module-NN/` | Module-level laboratory documentation and exercises |
| `labs/module-NN/README.md` | Module laboratory overview |
| `labs/module-NN/exercise-NN/` | Individual exercise implementation |
| `labs/module-NN/exercise-NN/README.md` | Exercise instructions and assessment |
| `tooling/` | Laboratory environment and validation scripts |
| `tooling/container/` | Container configuration |
| `tooling/vm/` | QEMU and virtual-machine configuration |
| `tests/tooling/` | Tests for laboratory scripts |
| `tests/infrastructure/` | Tests for environment and infrastructure configuration |
| `.github/workflows/` | CI workflows |
| `Makefile` | Root laboratory command interface |

Do not use ambiguous paths such as `Mxx/README.md`.

Module-level documentation belongs in `labs/module-NN/README.md`. Individual exercise documentation belongs in `labs/module-NN/exercise-NN/README.md`.

Do not introduce additional directories without a clear ownership or implementation requirement.

## 4. Laboratory exercise standard

Every exercise must follow a consistent structure.

Example:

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

The exercise README must document:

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

Exercise scripts must:

- Validate their inputs.
- Return meaningful exit codes.
- Avoid destructive operations.
- Report errors clearly.
- Avoid changing unrelated files or host configuration.
- Be safe to run repeatedly where applicable.

An exercise is not complete merely because its example program compiles. Its expected behaviour and assessment criteria must also be verified.

The module README must describe the module's laboratory work and link to its exercises. It must not replace the curriculum's module deliverables or exit criteria.

## 5. Execution environments

The laboratory supports three execution environments.

| Environment | Primary use | Limitations |
|---|---|---|
| Native Linux | System calls, debugging, performance, kernel interaction | Depends on host kernel, permissions, and hardware |
| Container | Repeatable builds and isolated userspace dependencies | Shares the host kernel |
| QEMU | Kernel development and boot experiments | KVM optional; TCG required |

### 5.1 Native Linux

Use the native environment when an exercise requires direct interaction with the host kernel or hardware.

Examples include:

- System calls and file descriptors.
- Process and signal behaviour.
- Thread scheduling.
- Virtual memory.
- Performance measurements.
- eBPF and kernel observability.
- `io_uring`.

Native exercises must report relevant host limitations, kernel version, permissions, and available capabilities.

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

Containers share the host kernel. They can provide userspace reproducibility, but they cannot independently validate kernel functionality that depends on a different kernel.

Any required host capability must be checked and reported.

### 5.3 QEMU environment

QEMU provides the virtual-machine environment for kernel and boot experiments.

Requirements:

- Use the pinned QEMU version.
- QEMU TCG must work without hardware virtualization.
- KVM may be used when available.
- Serial output must be available for early boot diagnostics.
- Guest and host settings must remain separate.
- VM scripts must validate required files and arguments.
- VM scripts must not modify host boot configuration.

TCG is the required execution path. KVM is an optional performance enhancement.

A successful KVM run does not replace the required TCG validation.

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

Diagnostic commands must report the required permission or capability rather than attempting to grant it.

Any exercise requiring elevated privileges must explain:

1. Why the privilege is necessary.
2. Which operation requires it.
3. What system state may change.
4. How to inspect the change.
5. How to restore the previous state, where restoration is possible.

Never require elevated privileges merely to simplify a test.

## 6. Laboratory commands

The root Makefile is intended to expose the following commands:

| Command | Behaviour |
|---|---|
| `make doctor` | Checks tool versions and host capabilities without modifying the system |
| `make bootstrap` | Validates configuration and creates required laboratory directories; installs nothing |
| `make check` | Runs all available laboratory checks |
| `make check MODULE=03` | Runs checks for one module and rejects invalid module identifiers |

These commands must not be considered available until the Makefile and corresponding scripts are implemented and tested.

### 6.1 Doctor statuses

`doctor.sh` must use these statuses:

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

Version parsing must be tool-specific. Do not assume every executable reports its version using the same format.

The doctor command must be read-only. It must not install tools, update packages, change permissions, or modify host configuration.

### 6.2 Exit codes

Laboratory commands use consistent exit-code semantics:

| Exit code | Meaning |
|---|---|
| `0` | All required checks passed |
| `1` | A required check failed |
| `2` | Invalid usage or configuration |
| `3` | One or more optional checks were skipped or unsupported; all required checks passed |

A skipped test is not a passing test.

If a check cannot run because of missing permissions, unsupported hardware, or unavailable kernel functionality, report it as skipped or unsupported with a reason.

Do not convert skipped tests into successful test results.

### 6.3 Check classification and CI handling

Exit code `3` is only for skipped or unsupported **optional** checks. A required check that cannot execute must not reduce to exit code `3`.

Each check must declare its classification before it runs.

| Classification | Passed | Failed | Skipped | Unsupported |
|---|---|---|---|---|
| Required | Pass | Fail | Fail | Fail |
| Optional | Pass | Fail | Warning | Warning |

A required check that cannot execute blocks the gate. An optional check that cannot execute produces a warning. A check — required or optional — that runs and fails produces a failure.

Standard shell and GitHub Actions execution treats nonzero exit codes as failures. A command returning `3` must not be passed directly to a workflow step that expects a zero exit status.

The CI adapter must:

1. Capture the laboratory command's original exit code.
2. Preserve the command output.
3. Read the classification of each check from the check's declaration.
4. Apply the classification matrix above.
5. Record skipped and unsupported checks in the job summary.
6. Return success only when every required check passed.
7. Preserve exit codes `1` and `2` as failures.
8. Never report skipped or unsupported checks as passed.

The workflow must distinguish:

- Passed checks.
- Failed checks.
- Skipped checks.
- Unsupported checks.
- Incomplete coverage (one or more optional checks did not execute).

A workflow with skipped optional checks may complete successfully with a warning, but it must not claim complete validation. A workflow with a skipped or unsupported required check must fail.

## 7. Module environment map

The following table identifies the normal execution environment for each module.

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
| M16 | Persistent network key-value server | Native or container |
| M17 | Attack, optimize, and document | Native or container |

Individual exercises may require additional host capabilities. Document those requirements in the exercise README.

## 8. Module-specific technical constraints

This section defines technical environment constraints. The curriculum remains authoritative for learning objectives, deliverables, and exit criteria.

### 8.1 M01 — Toolchain and build pipeline

- Use the pinned compiler and linker versions.
- Document compilation and linking stages.
- Explain the difference between hosted and freestanding builds.
- Document startup code and linking requirements for freestanding programs.
- Verify build outputs rather than relying only on successful compiler exit codes.
- Record compiler and linker versions used for each build.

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

For page-cache experiments, follow the same procedure as the curriculum's M06 card:

1. Use a disk-backed filesystem, not tmpfs.
2. `fsync` the file. Eviction does not discard dirty pages.
3. Unmap the relevant mapping.
4. Request eviction with `posix_fadvise(..., POSIX_FADV_DONTNEED)`.
5. Treat the advice as advisory and verify the observed result.
6. Only if needed, and with explicit approval, run `sync` and write `3` to `/proc/sys/vm/drop_caches`.
7. Map, access and measure.
8. Record the cache conditions and measurement limitations.

Writing `3` to `/proc/sys/vm/drop_caches` affects the entire system. It is not a routine laboratory operation and must never be automated.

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
- Do not assume that one `send()` or `recv()` corresponds to one complete application message.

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

The curriculum's M12 card defines the deliverables and exit criteria.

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

**Fuzzer choice.** libFuzzer is the default because it ships with Clang under Apache-2.0-with-LLVM-exceptions — no additional license, no extra install, and it matches the pinned compiler. AFL++ is the stretch option; the AGPL note in §2.4 explains why the default avoids it.

### 8.16 M16 — Persistent network key-value server

The server must document its persistence and durability contract.

#### 8.16.1 Log record format

The append-only log is a sequence of length-prefixed, self-describing records. Each record has the following layout:

| Offset | Size | Field | Value |
|---|---|---|---|
| 0 | 4 | `magic` | ASCII `WFRM` (`0x57 0x46 0x52 0x4D`) |
| 4 | 1 | `version` | Format version; `0x01` for the initial format |
| 5 | 1 | `type` | Record type; see table below |
| 6 | 2 | `reserved` | Must be `0x0000` |
| 8 | 8 | `sequence` | Monotonic `u64`, little-endian |
| 16 | 4 | `length` | Payload length in bytes, little-endian `u32` |
| 20 | `length` | `payload` | Serialized command or value |
| 20 + L | 4 | `crc32c` | CRC-32C over bytes `0` through `19 + L` |

Record types:

| Value | Type | Payload |
|---|---|---|
| `0x01` | `SET` | Key length (`u32`), key bytes, value length (`u32`), value bytes |
| `0x02` | `DEL` | Key length (`u32`), key bytes |
| `0x03` | `EXPIRE` | Key length (`u32`), key bytes, absolute expiry (`u64`) |
| `0x04` | `FLUSH` | Empty |

Constraints:

- Minimum record size: 24 bytes (header + checksum, empty payload).
- Maximum record size: 16 MiB (`0x0100_0000`). A record whose `length` field exceeds the maximum is corruption and must be rejected.
- `crc32c` uses the Castagnoli polynomial (`0x1EDC6F41`) with reflected input and output and the standard init and final XOR (`0xFFFFFFFF`).
- `sequence` must be strictly increasing across the log.
- `magic`, `version`, `type`, and `length` are fixed before the payload; the checksum covers all bytes of the record except itself.

#### 8.16.2 Recovery rules

- **Incomplete final record** — EOF reached while reading the header, or the payload is shorter than declared. The record was never acknowledged (acknowledgement only happens after the record is fully written), so it is discarded and replay stops.
- **Checksum failure** — a record with a well-formed header and complete payload whose CRC-32C does not match. This is corruption, whether final or not. Replay stops and the server refuses further writes.
- **Invalid header** — bad `magic`, unsupported `version`, unknown `type`, oversized `length`, or non-monotonic `sequence`. This is corruption. Replay stops and the server refuses further writes.
- **Corruption in the middle of the log** — always an error. Records are never silently skipped.
- **Recovery after corruption** — the server does not resume writes after detecting corruption without operator intervention. The error is logged with the file offset and a description.

#### 8.16.3 Durability contract

The server must document its persistence and durability contract.

Requirements:

- Define the log record format (see above).
- Append complete serialized records before acknowledging mutations.
- Handle partial writes and `EINTR`.
- Treat unrecoverable append failures as a reason to stop accepting writes.
- Document the configured synchronization policy.
- Distinguish process termination from kernel crash and power loss.
- Synchronize the parent directory after creating the log file.
- Detect and discard an incomplete final record during replay.
- Treat corruption in the middle of the log as an error.
- Never silently skip corrupted records.
- Report write and synchronization errors to clients.
- After an unrecoverable background synchronization failure, stop accepting writes **and log an error** describing the failure.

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
- Bad checksum on a complete record.
- Bad magic, version, type, or oversized length.
- Non-monotonic sequence number.
- Partial writes.
- Interrupted writes.
- Write failures.
- Synchronization failures.
- Background synchronization failures (including the logged error).
- Recovery behaviour after an interrupted operation.

`SIGKILL` tests process termination. It does not simulate a kernel crash or power loss. Those scenarios must be described separately, and any simulation must be labelled as such.

The curriculum's M16 card defines the deliverables, exit criteria, and durability contract table.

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
- Preserve the recorded baseline review date until a reviewed update is accepted.

### 9.4 CI constraints

- Do not assume KVM availability.
- Do not assume privileged container access.
- Do not require secrets for ordinary laboratory checks.
- Use minimum permissions.
- Keep secrets out of logs.
- Report unavailable tests explicitly.
- Distinguish passed, failed, skipped, and unsupported checks.
- Never report skipped tests as passed.
- Follow the classification matrix and exit-code adapter in §6.3.

## 10. Implementation milestones

Each milestone must be validated before starting the next.

| Milestone | Deliverable | Completion criteria |
|---|---|---|
| 1. Foundation | Layout, manifest, Makefile | Manifest parses, configuration validates, integration test passes |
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

Milestone 1 requires an integration test — not only version checks — because a pinned compiler can still be incompatible with a newer kernel or another pinned dependency.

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
5. Update the manifest and baseline review date.
6. Run affected laboratory checks.
7. Run the complete compatibility checks where necessary.
8. Update relevant documentation.
9. Submit the change for review.

Do not update a version solely because a newer release exists.

A version update must preserve the programme's stable-toolchain policy and must not introduce nightly, development, preview, or experimental dependencies.

## 12. References

### Boot and kernel

- [Limine bootloader](https://github.com/limine-bootloader/limine)
- [Limine boot protocol](https://github.com/limine-bootloader/limine-protocol/blob/trunk/PROTOCOL.md)
- [Rust `x86_64-unknown-none` target support](https://doc.rust-lang.org/rustc/platform-support/x86_64-unknown-none.html)
- [QEMU downloads](https://www.qemu.org/download/)
- [Linux kernel](https://kernel.org/)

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

- [eBPF](https://ebpf.io/)
- [Writing an OS in Rust](https://os.phil-opp.com/) — supplementary reading for M12; not the build specification
- [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)

### Repository

- [Curriculum (`index.md`)](index.md)
- [README](../README.md)
- [Contributing](../CONTRIBUTING.md)
- [MIT License (`LICENSE`)](../LICENSE)
- [CC BY 4.0 (`LICENSE-docs`)](../LICENSE-docs)
