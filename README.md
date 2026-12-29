# wireframe

**Bare metal to the wire.** A 17-module systems programming programme in C++, the kernel, Rust, and Zig — from toolchains and memory ownership, through syscalls, sockets, and `epoll`, to Rust, Zig, hardening, and a persistent Redis-style server.

## Start here

→ **[docs/index.md](docs/index.md)**

Everything lives in that file: scope, prerequisites, environment, the progress dashboard, all 17 module cards with checklists, stage gates, and logs. **`docs/index.md` is the single source of truth** — this README is a pointer, nothing more.

## What this is

A structured, self-paced engineering programme. Each module has a goal, topics, a deliverable, and exit criteria; each stage has a gate; each deviation gets logged. A module is `Done` only when every deliverable and exit criterion is checked — reading is not completion.

- **17 modules**, 5 stages, **51 weeks** at 10–15 hrs/week
- **Languages:** C++, Rust, Zig
- **Capstone:** a persistent Redis-style key-value server — built, attacked, optimized, documented

## What this is not

- Not a general-purpose programming curriculum — it stays in low-level systems engineering
- Not a collection of exercises — every module produces a working artifact you can measure, debug, and defend
- Not a roadmap — it is a project you execute

## Repository layout

```
wireframe/
├── README.md          # this file — a pointer
├── CONTRIBUTING.md    # house rules, PR scope, issue format
├── LICENSE            # MIT — code
├── LICENSE-docs       # CC BY 4.0 — written programme
└── docs/
    └── index.md       # the programme — canonical
```

As modules are completed, `labs/` and `logs/` will appear alongside `docs/`. They do not exist yet.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for issues, pull requests, and the house rules the docs obey.

## License

Dual-licensed:

- **Code** — everything under `labs/`, plus any scripts and the capstone — [MIT](LICENSE)
- **Written programme** — `docs/`, `README.md`, `CONTRIBUTING.md` — [CC BY 4.0](LICENSE-docs)

The split exists because prose and code want different grants. MIT is the default for source code; CC BY 4.0 is the standard for educational writing and preserves attribution while allowing reuse and translation.
