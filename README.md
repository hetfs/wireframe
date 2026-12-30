# Wireframe

**Bare metal to the wire.**

Wireframe is a 17-module Linux systems development programme covering C++, Linux internals, Rust, and Zig. It develops the skills to design, implement, debug, measure, and harden systems software.

The programme culminates in a persistent network key-value server.

## Start here

- [**Curriculum**](docs/index.md) — the authoritative programme plan: scope, prerequisites, modules, dependencies, stage gates, and assessment criteria.
- [**Laboratory specification**](docs/laboratory.md) — the technical design for tool versions, execution environments, infrastructure, and validation.

The curriculum is the single source of truth for programme requirements. The laboratory specification defines the intended technical environment; its presence does not mean that all laboratory tooling has been implemented.

## Programme overview

| Property | Description |
|---|---|
| Modules | 17 |
| Stages | 5 |
| Estimated duration | 51 weeks |
| Weekly workload | 10–15 hours |
| Platform | Linux |
| Primary architecture | x86-64 |
| Languages | C++, Rust, and Zig |
| Capstone | Persistent network key-value server |

The duration is an estimate, not a deadline. Module durations may change only when supported by evidence and approved through the programme's change process.

## Learning objectives

The programme develops practical competence in:

- Compiler toolchains, linking, and executable formats.
- C++ memory management, ownership, and resource lifetimes.
- Debugging, sanitizers, and memory analysis.
- Linux system calls, files, processes, and signals.
- Virtual memory, page faults, threads, and atomics.
- TCP networking and event-driven I/O.
- `epoll`, `io_uring`, and system observability.
- Rust ownership, `no_std`, asynchronous programming, and FFI.
- Zig memory management and compile-time programming.
- Software hardening, fuzzing, profiling, and performance analysis.
- Building and validating a persistent network service.

Wireframe is not a general-purpose programming course, a Linux distribution administration course, a certification programme, or an exam-preparation course.

Its scope excludes orchestration, high-performance computing, GPU programming, and Python.

Wireframe is currently maintained as a separate programme. Its future relationship with the Systems Engineering Programme remains undecided.

## Programme principles

- Complete module deliverables and verify every exit criterion before marking a module **Done**.
- Complete each stage gate before proceeding to the next stage.
- Follow documented module dependencies.
- Use stable, pinned tool versions.
- Do not weaken assessment requirements to complete a module.
- Record approved changes, waivers, and unsupported capabilities.
- Report skipped tests with reasons. A skipped test is not a passing test.
- Base performance conclusions on reproducible measurements.

See the [curriculum](docs/index.md) for the complete rules and assessment requirements.

## Repository structure

```
wireframe/
├── .github/
│   └── workflows/
├── docs/
│   ├── index.md
│   └── laboratory.md
├── labs/                  # Laboratory exercises
├── tooling/               # Toolchain and environment scripts
├── tests/                 # Laboratory and infrastructure tests
├── Makefile
├── README.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
```

The `labs/`, `tooling/`, `tests/`, `Makefile`, and `.github/` entries describe the intended project structure. Their implementation must be validated against the milestones in the [laboratory specification](docs/laboratory.md).

## Contributing

Corrections and verifiable improvements are welcome.

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or submitting a pull request. The curriculum structure, module dependencies, and assessment requirements remain fixed during programme execution unless a demonstrated error justifies a reviewed change.

## Licensing

This repository separates software licensing from written educational content:

- **Software and code** — [MIT License](LICENSE).
- **Written documentation and educational content** — [Creative Commons Attribution 4.0 International](LICENSE-docs).

Code samples in documentation are licensed under MIT ([LICENSE](LICENSE)); documentation prose is licensed under CC BY 4.0 ([LICENSE-docs](LICENSE-docs)). Third-party materials remain subject to their respective licenses.

See the license files for the applicable terms.
