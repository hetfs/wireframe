# Wireframe

Bare metal to the wire. A 17-module Linux systems programming programme in C++, Rust and Zig, from toolchains and memory ownership through system calls and networking to a hardened, persistent Redis-style server.

## Start here

- [Curriculum](docs/index.md): scope, prerequisites, modules, stage gates, progress and logs. This is the single source of truth.
- [Laboratory specification](docs/laboratory.md): tool versions, environments and checks. It describes the design, not finished tooling.

## Programme

- 5 stages, 17 modules
- About 51 weeks at 10–15 hours per week
- Linux only
- Capstone: build, test, harden, profile and document a key-value server

A module is Done only when every deliverable and exit criterion is verified. Reading alone does not count.

Wireframe is not a general programming course or a distribution administration course.

## Repository layout

```text
wireframe/
├── README.md
├── CONTRIBUTING.md
├── LICENSE          # MIT, code
├── LICENSE-docs     # CC BY 4.0, written content
└── docs/
    ├── index.md
    └── laboratory.md
```

`labs/` and `logs/` will be added when work needs them.

## Contributing

Corrections and focused improvements are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first.

## License

- Code: [MIT License](LICENSE)
- Written content: [Creative Commons Attribution 4.0 International](LICENSE-docs)
