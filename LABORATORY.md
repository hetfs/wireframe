# Wireframe Laboratory Specification

Defines the tools, environments, safety rules and validation requirements for Wireframe laboratories.

**Status:** Design specification; scripts and environments are not implemented.

**Platform:** Linux, x86-64 primary.

## Authority

The following documents govern curriculum and assessment requirements:

- [`COURSE.md`](COURSE.md) controls programme objectives, module order, dependencies, deliverables, progression and governance.
- [`module-00/index.md`](module-00/index.md) controls foundation requirements and progression.
- [`module-00/assessment.md`](module-00/assessment.md) controls foundation assessment criteria, project acceptance tests and evidence requirements.
- Individual module specifications control their respective learning outcomes, practical exercises, deliverables and exit criteria.

This specification defines laboratory infrastructure and technical validation. It cannot introduce or override curriculum requirements.

A file, command, environment or capability is implemented only when it exists and its tests pass.

## Version policy

Exact tool versions are defined in [`tooling/versions.env`](tooling/versions.env).

- Select the latest stable upstream release when establishing or updating the laboratory baseline.
- Pin every tool and dependency to an exact version, including its patch version.
- Do not use nightly, development, preview or release-candidate builds.
- Do not use floating versions, version ranges or unpinned branches.
- Do not enable unstable features or use `RUSTC_BOOTSTRAP`.
- Verify downloads using upstream checksums or signatures.
- Laboratory startup must never install, download or upgrade tools.
- A newer stable release triggers a review and retest of affected exercises.
- If a release fails an exercise, document the incompatibility and mark the affected capability unsupported. Do not silently fall back to an older release.
- Record the exact versions used for every validated build and test.

### Python runtime

Python is a laboratory tooling dependency, not a learner programming-language requirement.

Meson requires Python to run. The laboratory selects the latest stable Python release and records its exact version in `PYTHON_VERSION` in `tooling/versions.env`.

The selected Python version must satisfy the requirements of the pinned Meson release and the laboratory environment.

Validation must cover:

- Python installation and interpreter version.
- Meson execution using the selected Python interpreter.
- Meson configuration and generation of Ninja build files.
- A complete Meson and Ninja build.
- Reproducibility from a clean build directory.

Test Python and Meson independently before validating their combination. Do not silently substitute an older or incompatible Python version.

Python does not become a required learner programming language through its use in laboratory tooling.

### Other dependencies

| Dependency | Version or pin authority |
| --- | --- |
| Rust crates | `Cargo.toml` and `Cargo.lock` |
| Container base image | Immutable image digest |
| CI actions | Full commit SHA |
| `perf` | Version compatible with the running kernel |

Dependencies not listed in the manifest must still have an explicit version or compatibility policy before they become part of the validated baseline.

### Licensing

libFuzzer ships with Clang under Apache-2.0 with LLVM exceptions.

AFL++ is optional and licensed under AGPL-3.0-or-later. Its binaries are not redistributed.

Review applicable licences before distributing binaries, container images or other laboratory artifacts.

## Toolchain

The version manifest defines exact versions. This table defines each tool's responsibility.

| Tool | Role |
| --- | --- |
| Clang | Primary C++ compiler |
| GCC | C++ compiler compatibility checks |
| GNU Binutils | Object files, archives, symbols and ELF inspection |
| GNU Make | Handwritten Makefiles |
| CMake | Primary build-system generator |
| Meson | Alternative build-system generator |
| Ninja | Primary generated-build executor |
| Python | Meson runtime dependency |
| LLDB | Standard debugger |
| GDB | Accepted debugger alternative |
| Rust | Rust systems programming |
| Zig | Zig systems programming |

C++ work uses C++23. Clang is the primary compiler; GCC provides compatibility checks.

CMake is the primary build-system generator. Meson is an alternative generator. Ninja executes generated build files. GNU Make is used for handwritten Makefiles and is not a replacement for Ninja in the selected generated-build workflows.

## Baseline acceptance

Set `BASELINE_STATUS=TESTED` only when all required checks pass.

- [ ] Downloads and supplied artifacts are verified.
- [ ] Required tools match the exact versions in the manifest.
- [ ] Clang compiles and links C++23 projects.
- [ ] GCC compatibility checks pass.
- [ ] GNU Make builds and tests the handwritten Makefile exercises.
- [ ] CMake configures and builds the foundation and applicable exercises with Ninja.
- [ ] Meson runs with the selected Python version and builds applicable exercises with Ninja.
- [ ] Python and Meson compatibility is validated.
- [ ] Rust stable builds and tests pass.
- [ ] Zig stable builds and tests pass.
- [ ] Debugger checks pass with LLDB or the accepted GDB alternative.
- [ ] Sanitizers and applicable memory-analysis tools run.
- [ ] `io_uring`, eBPF and `perf` capabilities are checked against the running kernel.
- [ ] Container builds reproduce expected results.
- [ ] Laboratory scripts pass their safety and repeatability tests.

Record failures, limitations, host details and the exact test environment.

A version check alone does not establish acceptance. A skipped or unsupported check must never be reported as passed.

## Repository layout

Target layout; not all paths exist yet.

```text
wireframe/
├── .github/
│   └── workflows/            # Deferred
├── module-00/
│   ├── index.md
│   └── assessment.md
├── labs/
│   └── module-NN/
│       ├── README.md
│       └── exercise-NN/
├── tooling/
│   ├── versions.env
│   ├── doctor.sh
│   ├── bootstrap.sh
│   ├── check.sh
│   └── container/
│       └── Containerfile
├── tests/
│   ├── tooling/
│   └── infrastructure/
├── README.md
├── COURSE.md
├── LABORATORY.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
