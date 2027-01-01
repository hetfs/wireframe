<div align="center">
  
# Wireframe

**Bare metal to the wire**

</div>

A Linux systems development programme covering C++, Linux internals, Rust and Zig. It culminates in a measured, persistent network key-value server.

## Start here

| Document | Defines |
| --- | --- |
| [Foundation Pathway](module-00/index.md) | Entry competencies, projects and readiness requirements |
| [Foundation assessment](module-00/assessment.md) | Pass criteria, project tests and evidence record |
| [Curriculum](COURSE.md) | Core modules, dependencies, stage gates and assessment |
| [Laboratory specification](LABORATORY.md) | Tool versions, environments, safety and validation |

The first three control learning requirements. The laboratory specification cannot override them.

New learners start with the Foundation Pathway diagnostic. Entry to the core curriculum requires all three foundation projects and **Competent** decisions for all 28 competencies.

## Programme

| Component | Planning baseline | Weekly workload |
| --- | ---: | --- |
| Foundation Pathway | 6 weeks | 10 hours |
| Core: 17 modules, 5 stages | 72 weeks | 10–15 hours |
| Combined | 78 weeks | |

Durations are estimates, not deadlines or completion caps.

**Platform:** Linux, x86-64 primary

**Out of scope:** distribution administration, orchestration, HPC, GPU programming, Python and certification preparation

## Status

**Established:** programme structure and planning baselines.

**Planned:** laboratory scripts, environments, exercises, tests and CI. See the [laboratory milestones](LABORATORY.md#milestones).

**Unresolved:** the relationship with the separate Systems Engineering Programme.

## Repository

```text
wireframe/
├── .clang-format
├── .editorconfig
├── module-00/
│   ├── index.md           # Foundation Pathway
│   └── assessment.md      # Foundation assessment
├── tooling/
│   └── versions.env       # Tool version manifest
├── COURSE.md              # Core curriculum
├── LABORATORY.md          # Laboratory specification
├── README.md
├── CONTRIBUTING.md
├── LICENSE
└── LICENSE-docs
```

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or pull request. Changes to curriculum structure, dependencies or assessment require review.

## Licensing

- Code, including documentation samples: [MIT](LICENSE)
- Documentation and educational content: [CC BY 4.0](LICENSE-docs)
- Third-party material: its respective licence
