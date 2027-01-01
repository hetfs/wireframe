# Wireframe Laboratory Specification

Defines the tools, environments, safety rules and validation requirements for Wireframe.

**Status:** Design specification; scripts and environments are not implemented.

**Platform:** Linux, x86-64 primary.

## Authority

The following documents govern curriculum and assessment requirements:

- [`COURSE.md`](COURSE.md) controls programme objectives, module order, dependencies, deliverables and progression.
- [`module-00/index.md`](module-00/index.md) controls foundation requirements.
- [`module-00/assessment.md`](module-00/assessment.md) controls foundation assessment criteria and project acceptance tests.
- Individual module specifications control their respective learning outcomes, practical work, deliverables and exit criteria.

This specification governs laboratory tooling, execution environments, safety and technical validation. It cannot introduce curriculum requirements, override module specifications or expand the approved programme scope.

A documented tool, script or capability is not considered implemented or validated until it exists and its applicable tests pass.

## Version policy

Exact tool versions are defined in [`tooling/versions.env`](tooling/versions.env).

- Use the latest stable upstream release for each tool when establishing or updating the laboratory baseline.
- Pin every selected tool to an exact version, including its patch version where applicable.
- Do not use nightly, development, preview or release-candidate builds, unstable features or `RUSTC_BOOTSTRAP`.
- Do not use floating versions, version ranges or unpinned branches.
- Verify downloads with upstream checksums or signatures.
- Laboratory startup must never install or upgrade tools.
- A newer stable upstream release makes the corresponding pin subject to review. Update and retest affected exercises before adopting it.
- If a release fails an exercise, record the incompatibility and mark the affected capability unsupported. Do not silently downgrade.
- Record the exact versions used for every validated build and test.
- Distinguish a version check from a successful build or capability test.

### Toolchain and build-system requirements

The following tools have distinct responsibilities. Their roles must remain clear in module specifications and laboratory instructions.

| Tool | Manifest variable | Role |
| --- | --- | --- |
| Clang | `CLANG_VERSION` | Primary C++ compiler |
| GCC | `GCC_VERSION` | C++ compatibility compiler |
| GNU Binutils | `BINUTILS_VERSION` | Object, archive, symbol, ELF and linker inspection |
| GNU Make | `MAKE_VERSION` | Executes handwritten Makefiles |
| CMake | `CMAKE_VERSION` | Primary build-system generator |
| Meson | `MESON_VERSION` | Alternative build-system generator |
| Ninja | `NINJA_VERSION` | Primary executor for generated CMake and Meson build files |
| Python | `PYTHON_VERSION` | Runtime dependency for Meson |
| LLDB | `LLDB_VERSION` | Standard debugger |
| GDB | `GDB_VERSION` | Accepted debugger alternative |

CMake and Meson describe and generate build instructions. Ninja executes generated `build.ninja` files. GNU Make executes Makefiles and is used separately for handwritten Makefile exercises.

Do not describe CMake or Meson as build executors, or Ninja as a build-system generator.

### Meson and Python runtime

Meson 1.12.1 requires Python 3.15 or newer.

Wireframe will use the latest stable Python release supported by the laboratory environment and compatible with the selected Meson version.

The following requirements apply:

- Select the latest stable upstream Python release when establishing or updating the laboratory baseline.
- Record its exact version in `PYTHON_VERSION` in `tooling/versions.env`.
- Do not use Python prereleases or development builds.
- Review and validate a newer stable Python release before updating the baseline.
- The Python runtime is a laboratory tooling dependency, not a Wireframe curriculum programming language.
- Python is not an additional learner programming requirement.
- The runtime must be available before Meson is invoked.
- Check the Python and Meson versions independently.
- Verify that the selected Python release works with the pinned Meson version.
- Do not silently substitute an older or incompatible Python runtime.
- Ninja 1.13.2 is the selected Meson backend executor.

Meson installation and runtime requirements: [Meson 1.12.1 documentation](https://github.com/mesonbuild/meson/blob/1.12.1/docs/markdown/Getting-meson.md).

### Other dependencies

| Dependency | Pin or control |
| --- | --- |
| Rust crates | `Cargo.toml` and `Cargo.lock` |
| Zig dependencies | Exact versions and recorded dependency state |
| Container base image | Immutable image digest |
| CI actions | Full commit SHA |
| `perf` | Version compatible with the running kernel |

Only introduce additional dependencies when a module specification requires them.

### Licensing

libFuzzer ships with Clang under Apache-2.0 with LLVM exceptions.

AFL++ is optional and licensed under AGPL-3.0-or-later. Its binaries are not redistributed.

Review applicable licences before distributing binaries, container images or other laboratory artifacts.

## Acceptance

Set `BASELINE_STATUS=TESTED` only when all applicable baseline checks have been completed successfully.

- [ ] Tool downloads and integrity checks are verified.
- [ ] Manifest entries parse and match the installed tool versions.
- [ ] Python is the latest stable release selected for the validated laboratory baseline.
- [ ] The Python runtime satisfies the Meson minimum version.
- [ ] Meson runs successfully with the selected Python runtime.
- [ ] Ninja executes generated Meson build files.
- [ ] C++23 builds pass with Clang.
- [ ] GCC compatibility builds pass.
- [ ] GNU Make executes the required handwritten Makefile exercises.
- [ ] CMake configures and builds the applicable projects with Ninja.
- [ ] Meson configures and builds the applicable projects with Ninja.
- [ ] Foundation projects build and pass their acceptance tests.
- [ ] Rust and Zig builds pass for the applicable completed module exercises.
- [ ] Sanitizers and memory-analysis tools run where required.
- [ ] `io_uring`, eBPF and `perf` capabilities are checked against the running kernel where required.
- [ ] Container builds reproduce their documented results.

Do not make QEMU, a bootloader, a guest kernel or a kernel boot test a Wireframe baseline requirement.

Record failures, limitations, skipped checks and the test environment. A version check alone does not establish acceptance.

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
