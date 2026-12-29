# Wireframe Laboratory Implementation

**Status:** design specification · **Policy:** every tool pinned to the last stable release.

This document defines how the 17 modules of Wireframe become executable laboratories: reproducible environments, per-module lab skeletons, automated checks where possible, rubrics where not, and CI that validates infrastructure without pretending to grade a learner.

---

## 1. Design goals

1. **One lab per module.** A module is not "done" because the learner read a chapter; it is done when the lab's checks pass and the rubric items are satisfied.
2. **Reproducible from a pinned manifest.** Every tool version is recorded in `tooling/versions.env`. `make doctor` fails if the host does not match.
3. **Two execution planes.** Stages 1–2 run in containers; Stages 3–5 run in a QEMU VM. The kernel is the subject of the programme, so the learner must not be inside a container that hides it.
4. **Automate what can be automated, rubric what cannot.** Exit criteria like "explain why `read()` can return fewer bytes" are assessed by a rubric and an oral check, not by a test.
5. **Labs are starting points, not solutions.** Each lab ships a skeleton, a build system, and tests; the learner writes the implementation.

---

## 2. Pinned toolchain manifest

> **⚠️ Verify before pinning.** Every version below is a placeholder to be filled at commit time from the source URL in the right column. Do not copy numbers without checking the source. "Last stable" is defined as the most recent release marked stable on that project's own release page, at the date the manifest is committed.

The manifest is `tooling/versions.env`; this table is the human-readable mirror.

| Component | Version | Source to check |
|---|---|---|
| Clang / LLVM | `<pin>` | https://releases.llvm.org/ |
| GCC | `<pin>` | https://gcc.gnu.org/releases.html |
| Rust stable | `<pin>` | https://releases.rs/ |
| Rust nightly | `<pin>` via `rust-toolchain.toml` | https://rust-lang.github.io/rustup/ |
| Zig | `<pin>` | https://ziglang.org/download/ |
| Linux kernel (stable) | `<pin>` | https://www.kernel.org/ |
| QEMU | `<pin>` | https://www.qemu.org/download/ |
| liburing | `<pin>` | https://github.com/axboe/liburing/releases |
| GDB | `<pin>` | https://sourceware.org/gdb/current/ |
| Valgrind | `<pin>` | https://valgrind.org/downloads/current.html |
| strace | `<pin>` | https://strace.io/ |
| bpftrace | `<pin>` | https://github.com/bpftrace/bpftrace/releases |
| AFL++ | `<pin>` | https://github.com/AFLplusplus/AFLplusplus/releases |
| CMake | `<pin>` | https://cmake.org/download/ |
| libFuzzer | bundled with pinned Clang | — |
| perf | tied to pinned kernel | https://www.kernel.org/ |

**Not pinned deliberately:** `make`, `git`, `ninja`, and other host utilities. The manifest pins only what changes lab behaviour.

**Distribution floor:** a distribution that ships the pinned kernel and Clang, or one on which they can be installed from the source above. The container base image and the VM image are pinned by digest in their respective build files, not by tag.

---

## 3. Repository layout

```text
wireframe/
├── README.md
├── CONTRIBUTING.md
├── LICENSE
├── LICENSE-docs
├── docs/
│   ├── index.md                 # programme, dashboard, module cards
│   └── laboratory.md            # this document
├── tooling/
│   ├── versions.env             # pinned versions
│   ├── bootstrap.sh             # install/check host tools
│   ├── doctor.sh                # verify host matches manifest
│   ├── setup-host.sh            # perf_event_paranoid, io_uring sysctls
│   ├── container/
│   │   ├── Containerfile        # Stages 1–2
│   │   └── build.sh
│   └── vm/
│       ├── cloud-init.yaml      # VM provisioning
│       ├── run-vm.sh            # launch QEMU
│       └── README.md
├── labs/
│   ├── M01/
│   │   ├── README.md            # lab brief: what to build
│   │   ├── Makefile
│   │   ├── src/                 # skeleton
│   │   ├── tests/               # assessment harness
│   │   ├── rubric.md            # manual criteria
│   │   └── check.sh             # entry point
│   ├── M02/
│   └── ...
└── .github/
    └── workflows/
        ├── toolchain.yml        # version drift check
        └── lab-smoke.yml        # builds lab skeletons
```

**Rule:** `labs/Mxx/` is created just before the learner starts Mxx. Do not pre-create all 17 labs; a lab that has never been used is a guess.

---

## 4. Lab template

Every lab follows the same shape. The variation is in `tests/` and `rubric.md`, not in the directory structure.

```text
labs/Mxx/
├── README.md          # goal, topics, deliverable, exit criteria, resources
├── Makefile           # build, test, check, clean
├── src/               # starter code or empty directory
├── tests/             # automated checks
├── expected/          # reference outputs, optional
├── rubric.md          # manual assessment criteria
└── check.sh           # runs make test + prints pass/fail
```

`README.md` is the lab brief. It repeats the module card from `docs/index.md`, but only the parts the learner needs while sitting in front of the lab: the goal, the deliverables, the exit criteria, and the resource references. It does not duplicate the dashboard.

`Makefile` exposes at least:

```makefile
build:    # compile the lab
test:     # run automated checks
check:    # build + test + rubric reminder
clean:    # remove build artefacts
```

`check.sh` is the entry point used by the learner and by CI:

```bash
#!/usr/bin/env bash
set -euo pipefail
make -C "$(dirname "$0")" build test
printf '\nAutomated checks passed. Now complete rubric.md.\n'
```

**Lab brief is not a solution.** `src/` starts with only what is needed to compile: a `main.cpp` that prints "TODO", a `Makefile` target, a test file that fails until implemented. The learner fills the rest.

---

## 5. Environment strategy

### 5.1 Two execution planes

| Stage | Plane | Why |
|---|---|---|
| Stage 1–2 (M01–M07) | Container | Toolchain, syscalls, processes, virtual memory work fine under a shared kernel. |
| Stage 3–5 (M08–M17) | QEMU VM | `epoll`, `io_uring`, `perf`, eBPF, and QEMU itself do not behave correctly in most containers. |
| M12 (Rust kernel) | QEMU VM, nested KVM | The lab boots a kernel image; it cannot run in a container. |

### 5.2 Container plane (Stages 1–2)

`tooling/container/Containerfile`:

```dockerfile
FROM <pinned-distro-image>@sha256:<digest> AS base
RUN dnf -y install \
    clang gcc gcc-c++ \
    gdb valgrind strace \
    cmake ninja-build make git \
    libasan libubsan libtsan \
 && dnf clean all
WORKDIR /work
```

Build and run:

```bash
podman build -f tooling/container/Containerfile -t wireframe/stage12:latest .
podman run --rm -it -v "$PWD/labs:/work/labs:Z" wireframe/stage12:latest
```

Pin the base image by digest in CI. The tag is for humans.

### 5.3 VM plane (Stages 3–5)

`tooling/vm/run-vm.sh` boots a cloud image with:

- the pinned stable kernel (or the distribution kernel if it is at least the pinned version)
- pinned QEMU
- `perf`, `bpftrace`, `liburing`, `strace`, `valgrind`, `clang`, `gcc`, `rust`, `zig`
- a shared folder mount from the host repo

The VM is provisioned with `cloud-init.yaml` and a pinned package list derived from `versions.env`. The learner works inside the VM for M08–M17.

**Why not a container for Stage 3?** Because `epoll` and `io_uring` are kernel features; a container shares the host kernel, which is exactly the layer the programme is teaching. The VM gives the learner a kernel they can inspect, profile, and break.

### 5.4 Host setup

`tooling/setup-host.sh` performs the privileged operations that cannot be done inside a container or without root:

```bash
# perf
sysctl -w kernel.perf_event_paranoid=1

# io_uring (optional, for M10)
sysctl -w kernel.io_uring_disabled=0

# eBPF (M11 stretch)
# requires CAP_BPF and CAP_PERFMON, or root
```

It prints a warning and does not run automatically. The learner must invoke it deliberately, because these settings change the host kernel's behaviour.

---

## 6. Bootstrap and doctor

### 6.1 `tooling/versions.env`

```bash
CLANG_VERSION=<pin>
GCC_VERSION=<pin>
RUST_VERSION=<pin>
ZIG_VERSION=<pin>
KERNEL_VERSION=<pin>
QEMU_VERSION=<pin>
LIBURING_VERSION=<pin>
GDB_VERSION=<pin>
VALGRIND_VERSION=<pin>
STRACE_VERSION=<pin>
BPFTRACE_VERSION=<pin>
AFLPP_VERSION=<pin>
CMAKE_VERSION=<pin>
```

### 6.2 `tooling/bootstrap.sh`

Installs the pinned versions on the host when the distribution repositories lag behind. Idempotent: it checks each version and installs only what is missing.

### 6.3 `tooling/doctor.sh`

The important script. It verifies that the host or container matches the manifest and prints a table of expected vs. actual. Exit code 0 only if everything matches.

```bash
#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/versions.env"

fail=0
check() {
  local name="$1" expected="$2" actual="$3"
  printf '%-16s expected %-14s actual %-14s %s\n' \
    "$name" "$expected" "$actual" \
    "$([[ "$expected" == "$actual" ]] && echo OK || echo MISMATCH)"
  [[ "$expected" == "$actual" ]] || fail=1
}

check clang    "$CLANG_VERSION"    "$(clang --version | awk 'NR==1{print $3}')"
check gcc      "$GCC_VERSION"      "$(gcc -dumpversion)"
check rustc    "$RUST_VERSION"     "$(rustc --version | awk '{print $2}')"
check zig      "$ZIG_VERSION"      "$(zig version)"
check qemu     "$QEMU_VERSION"     "$(qemu-system-x86_64 --version | awk 'NR==1{print $3}')"
check gdb      "$GDB_VERSION"      "$(gdb --version | awk 'NR==1{print $4}')"
check valgrind "$VALGRIND_VERSION" "$(valgrind --version | awk '{print $2}')"
check strace   "$STRACE_VERSION"   "$(strace -V | awk '{print $3}')"

exit "$fail"
```

`make doctor` in the repo root calls this script. CI runs it on every push.

---

## 7. Per-module lab map

This table is the implementation plan for `labs/`. Each row states what the lab contains and how it is checked.

| Module | Lab artifact | Automated check | Manual / rubric |
|---|---|---|---|
| M01 | Three-TU C++ program, Makefile with Clang and GCC configurations | `make build` succeeds for all six build variants; `readelf` output present | Explain `.cpp`→process path; identify own function in disassembly |
| M02 | `Buffer` + `Arena` | Unit tests under ASan and UBSan | Explain moved-from state; Rule-of-0 class |
| M03 | Buggy program with four bug classes | `run_sanitizers.sh` runs ASan, UBSan, TSan, Valgrind; each tool reports the expected class | Root-cause writeup for each bug; core-dump diagnosis |
| M04 | `cat` clone, raw and stdio versions | Behavioural tests; `strace -c` output compared | Explain FD inheritance; partial reads |
| M05 | Shell with pipelines, jobs, `tcsetpgrp` | PTY-driven test script: pipelines, `SIGINT`, `SIGTSTP`, `jobs` output, zero zombies | Explain terminal handoff; `printf` in signal handler |
| M06 | `mmap` eviction and fault-count program | Runs with cache eviction; compares `minflt`/`majflt`; guard page `SIGSEGV` | Explain COW; readahead effect |
| M07 | SPSC ring buffer | TSan-clean repeated stress test, 1 producer / 1 consumer | Justify every memory order; second-producer analysis |
| M08 | Length-prefixed echo server | Partial-write tests; garbage-input harness; clean `SIGINT` shutdown | Explain TCP message boundaries; `TIME_WAIT` |
| M09 | `epoll` server and load generator | 1,000-connection test; drain-bug reproduction and fix | Explain LT/ET choice; slow-client protection |
| M10 | `liburing` file copier | Benchmark against `read`/`write`; SQE/CQE lifecycle tests | Explain registration cost; queue-full behaviour |
| M11 | Flame graphs of M09 under load | `perf` runs produce graphs; three hotspot files exist | Explain inlining effect; choose `perf` vs. tracing |
| M12 | `no_std` kernel in QEMU | QEMU boot, serial output contains expected line | Explain boot path; justify one `unsafe` block |
| M13 | Rust FFI library called from C++ | Link and run test; ownership contract file exists | Explain soundness; who frees memory |
| M14 | Zig two-allocator program and C interop | `zig test`; two allocator runs; pinned version recorded | Explain `comptime`; every allocation site |
| M15 | Fuzz target for M08 parser | Fuzzer runs; bug found or seeded and labelled; regression test passes | Explain memory bug → code execution; hardening limits |
| M16 | `kv-server` | Protocol tests; `kill -9` recovery; durability setting documented | Defend event-loop and threading choices |
| M17 | Security report, optimized path, talk | Report exists; before/after benchmarks; talk recording or outline | Defend architecture; three next changes |

**Automation boundary:** any check that requires human judgement — "explain why", "defend the choice", "justify the memory order" — lives in `rubric.md`. Everything else is a script. This keeps `check.sh` honest: it never claims to have assessed an explanation.

---

## 8. Assessment model

A lab is **green** when:

1. `./check.sh` exits 0.
2. Every item in `rubric.md` is checked by the learner and countersigned by a reviewer (or by the learner after a cooling-off period).
3. The deliverable path in `docs/index.md` exists.

`rubric.md` is a checklist, not an essay:

```markdown
# M06 rubric

- [ ] I can explain why touching one byte of a large allocation is cheap.
- [ ] I can explain minor vs. major faults in terms of kernel work.
- [ ] I can explain copy-on-write for `fork()` and `MAP_PRIVATE`.
- [ ] I can explain how cache state and readahead affect my fault counts.
- [ ] My `M06/README.md` includes an annotated memory map and a fault table.
```

The reviewer's job is to ask "explain this" until the answer is fluent. If the answer is not fluent, the rubric item is not checked.

---

## 9. CI

CI validates the **infrastructure**, not the learner's solutions. Two workflows:

### `toolchain.yml`

Runs on every push and pull request:

1. `tooling/doctor.sh` against the container image.
2. `make -C labs/Mxx build` for every lab that exists.
3. Fails if `versions.env` has drifted from the container's installed versions.

### `lab-smoke.yml`

Runs nightly, with a self-hosted runner that has the QEMU VM:

1. Boots the VM.
2. Runs `tooling/doctor.sh` inside the VM.
3. Runs `make -C labs/Mxx build` for Stage 3–5 labs.
4. Does **not** run `check.sh` for learner-owned implementations, because those are supposed to fail until written. It runs `check.sh --infrastructure`, which only verifies that the harness itself works.

The distinction matters: CI must never be a green light for a lab the learner has not done.

---

## 10. Implementation sequence

Do not build all 17 labs before starting. Build in this order:

1. **Tooling first.** `versions.env`, `doctor.sh`, `Containerfile`, `run-vm.sh`. A lab without a doctor is a lab that will fail on someone else's machine.
2. **M01–M03 labs** before starting Stage 1. These are the smallest and they exercise the container plane.
3. **M04–M07 labs** before Stage 2. Add PTY tests for M05 and root-required tests for M06.
4. **M08–M11 labs** before Stage 3. This is when the VM becomes mandatory.
5. **M12–M15 labs** before Stage 4. M12 is the hardest lab to scaffold; budget time for the QEMU boot harness.
6. **M16–M17** are capstone-shaped: the lab is a skeleton and a test harness, not a starter implementation.

Each lab creation is a pull request with: `labs/Mxx/README.md`, `Makefile`, `src/` skeleton, `tests/`, `rubric.md`, `check.sh`. The PR is not merged until `make -C labs/Mxx build` passes on both Clang and GCC.

---

## 11. Version bump policy

- Versions change only by pull request, and the PR must update `versions.env`, the table in this document, and the container/VM image digest in one commit.
- A version bump is **not** a curriculum change. It does not touch module cards or the dashboard.
- Security releases are bumped immediately; feature releases are batched at stage boundaries.
- If a pinned version is unavailable on a supported distribution, the lab records the distribution's version in `labs/Mxx/README.md` and `doctor.sh` accepts either — but the baseline remains the pinned version.

---

## 12. Integration with `docs/index.md`

Add one line to the Contents and one section link:

```diff
 - [Environment](#environment)
+- [Laboratory](#laboratory)
 - [Toolchain rationale](#toolchain-rationale)
```

and after the Environment section:

```markdown
## Laboratory

The laboratory implementation — pinned toolchain, container and VM planes,
lab template, per-module harness map, assessment model, and CI — is specified
in [laboratory.md](laboratory.md).

Quick start:

    make doctor
    make -C labs/M01 check
```

`docs/laboratory.md` is this document. `docs/index.md` stays the programme; `docs/laboratory.md` is the implementation. They link to each other and do not duplicate content: the index owns the curriculum, the laboratory owns the environment.
