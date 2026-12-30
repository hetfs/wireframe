# Wireframe Laboratory Specification

**Status:** Design specification
**Platform:** Linux only
**Versions checked:** 2026-12-30

## 1. Scope

This document defines the laboratory tools, environments and checks. The curriculum defines objectives, module order, gates and assessment.

## 2. Version policy

### 2.1 Rules

- Use the latest stable upstream release of every tool, library and dependency.
- Do not use nightly, development, preview, release-candidate or experimental releases.
- Do not use nightly-only language or tool features, including through `RUSTC_BOOTSTRAP`.
- Pin exact versions. Laboratory startup never upgrades anything.
- Do not substitute an older distribution package. Use the official binary or build from the release source.
- Verify downloads with the upstream checksum or signature.

"Latest stable" means latest on the recorded check date. A scheduled CI job reports newer releases. Updates are reviewed changes.

### 2.2 Manifest: `tooling/versions.env`

```bash
VERSIONS_CHECKED=2026-12-30

CLANG_VERSION=23.1.8      # includes libFuzzer and sanitizers
GCC_VERSION=16.2.0
RUST_VERSION=1.101.0
ZIG_VERSION=0.17.1
QEMU_VERSION=11.2.0
LIBURING_VERSION=2.16
GDB_VERSION=18.1
VALGRIND_VERSION=3.28.1
STRACE_VERSION=7.4
BPFTRACE_VERSION=0.27.1
AFLPP_VERSION=5.03c
CMAKE_VERSION=4.5.2
NINJA_VERSION=1.13.2
```

### 2.3 Other dependencies

| Dependency | Rule |
|---|---|
| Rust crates | Latest stable; locked in `Cargo.lock` |
| Container base image | Latest stable distribution release; pinned by digest |
| CI actions | Latest stable release; pinned by commit SHA |
| Guest kernel | Latest stable, not a release candidate; exact version recorded |
| `perf` | Must match the running kernel |
| Other tools (Make, binutils, linters, Vale) | Add to the manifest after verification, before first use |

The host kernel is not changed by laboratory tooling. Checks report its version and missing features.

### 2.4 Unresolved

- [ ] **M12 boot path:** choose and prototype one that builds with stable Rust.
- [ ] **Flame graph scripts:** if no tagged release exists, approve a commit-pin exception or choose another tool.
- [ ] **Compatibility:** build and test the pinned set together.

## 3. Repository layout

```text
wireframe/
├── .github/workflows/     # documentation.yml, laboratory.yml
├── docs/                  # index.md, laboratory.md
├── labs/module-NN/
├── tooling/
│   ├── versions.env
│   ├── doctor.sh
│   ├── bootstrap.sh
│   ├── check.sh
│   ├── container/Containerfile
│   └── vm/                # build.sh, run.sh, README.md
├── tests/                 # tooling/, infrastructure/
├── Makefile
└── README.md, CONTRIBUTING.md, LICENSE, LICENSE-docs
```

## 4. Laboratory template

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

Each `README.md` states the module, objectives, prerequisites, tools, build, run, test, assessment criteria and troubleshooting.

Tests cover success and failure cases. Scripts validate input, return meaningful exit codes and avoid destructive actions.

## 5. Execution environments

| Environment | Use | Limits |
|---|---|---|
| Native | Kernel, debugging and performance work | Depends on host kernel and permissions |
| Container | Repeatable builds and tests | Shares the host kernel |
| QEMU | Kernel and boot work | KVM optional; TCG fallback |

- Containers are not privileged by default.
- `perf`, eBPF and `io_uring` may be restricted; check at runtime.
- Keep host and guest settings separate.
- Changes such as `perf_event_paranoid`, `io_uring_disabled` or `drop_caches` need explicit approval.

## 6. Tooling commands

| Command | Behavior |
|---|---|
| `make doctor` | Checks versions and capabilities; changes nothing |
| `make bootstrap` | Validates and creates laboratory directories; installs nothing |
| `make check` | Runs all checks |
| `make check MODULE=03` | Runs one module; rejects unknown values |

Doctor statuses: `OK`, `MISSING`, `MISMATCH`, `UNSUPPORTED`, `WARNING`. Each failure includes a remedy. Version parsing is tool-specific.

## 7. Module map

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
| M16 | kv-server | Native or container |
| M17 | Attack, optimize, document | Native or container |

## 8. Module constraints

| Module | Constraint |
|---|---|
| M01 | Document startup code and linking for freestanding builds |
| M03 | Build sanitizer variants separately; run Valgrind without them |
| M06 | `POSIX_FADV_DONTNEED` is a hint; flush and unmap first, then measure |
| M12 | Stable Rust only. Custom target JSON with `build-std` is not allowed. Use the Writing an OS in Rust tutorial as reading, not as the build recipe. Evaluate `x86_64-unknown-none` with a stable-compatible bootloader |
| M13 | Do not use Miri or nightly Rust sanitizers. Document FFI ownership, lengths, errors, thread safety and panics |
| M14 | Use `addTranslateC`, not `@cImport`. Examples must build with the pinned Zig |
| M15 | Use libFuzzer or AFL++ directly; do not use `cargo-fuzz` if it requires nightly |
| M16 | State the fsync policy and which failures were tested |
| M17 | Report threats, findings, reproduction, fixes, regression tests and residual risk |

## 9. Continuous integration

- **Documentation:** Markdown lint, Vale, links, structure.
- **Laboratory:** shell syntax, manifest format, builds, tests.
- **Versions:** scheduled report of newer stable releases.
- Do not assume KVM or privileged access.
- Report unavailable tests as skipped, with a reason, never as passed.
- Use minimum permissions and keep secrets out of logs.

## 10. Implementation milestones

Validate each milestone before starting the next.

| Milestone | Deliverable | Done when |
|---|---|---|
| 1. Foundation | Layout, manifest, `Makefile` | Manifest parses |
| 2. Doctor | `doctor.sh` | All statuses tested; host unchanged |
| 3. Bootstrap | `bootstrap.sh`, commands | Safe to repeat; bad arguments rejected |
| 4. Container | `Containerfile` | Pinned versions pass |
| 5. QEMU | VM scripts | Boots with KVM and TCG |
| 6. Template | First laboratories | Tests and assessment work |
| 7. Modules | M01–M17 laboratories | All mapped and passing or marked unsupported |
| 8. CI | Workflows and tests | Checks run; skips are explicit |

## 11. Updating a version

1. Check the official upstream release.
2. Review breaking changes.
3. Update the manifest and check date.
4. Run the affected laboratories.
5. Update documentation and submit for review.
