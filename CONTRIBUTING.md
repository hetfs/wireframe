# Contributing

This repository is a curriculum being executed by its author. Contributions are welcome, but the project's shape is fixed while it is being run — the 17 modules, 5 stages, dependency graph, and stage gates are not open for redesign. Corrections and improvements within that shape are welcome.

The programme lives in **[docs/index.md](docs/index.md)**. Read it before opening an issue or PR.

## Best way to contribute: open an issue

The highest-value contributions right now are corrections, not additions:

- **Factual errors** — wrong chapter numbers, wrong tool versions, commands that don't work as written, book references that have moved. The author has not re-checked every reference against current editions; anything you can verify is worth flagging.
- **Environment gaps** — if a module's instructions fail on a distribution or kernel version within the stated baseline, open an issue with the exact command and output.
- **Dependency edges** — if a hard dependency is missing or wrong, say so. The dependency table is the one place where curriculum design is genuinely open to correction.
- **Assessment criteria that can't be tested** — exit criteria should be checkable. If one isn't, flag it.

**Title format:** `<module-id>: <short description>` — e.g. `M05: TLPI chapter reference out of date`.

**What to include for an environment issue:** distribution, `uname -r`, compiler version (`gcc --version` or `clang --version`), exact command, and the output. Without those it can't be reproduced.

## Pull requests

Keep them small, focused, and documentation-only unless a `labs/` directory exists.

**Good PRs:**
- Fix a typo, broken link, or wrong command
- Correct a reference (chapter, section, tool version)
- Add or tighten an exit criterion, with a reason in the description
- Add a note to the change log for a waiver the author has already recorded

**PRs that will be declined:**
- Restructuring `docs/index.md` into multiple files — it is the single source of truth by design
- Adding modules, changing stage boundaries, or renumbering — the 17/5 structure is fixed
- Editing dashboard status, dates, or hours for a module you did not complete
- Adding a tool, service, or framework the programme doesn't currently use
- Cosmetic rewrites (spelling reform, heading style, line wrapping) that don't fix an error

One PR per concern. If you're changing both a reference and an exit criterion, that's two PRs.

## House rules the docs obey

Any PR must preserve these, or it isn't ready:

1. **`docs/index.md` is the single source of truth.** The README is a pointer. Don't create parallel curriculum files — merge into `docs/index.md`.
2. **The dashboard owns status, dates, and hours.** Module cards carry none. Don't add them back.
3. **Modules are `Done` only when deliverables and exit criteria are checked.** Don't mark anything Done that isn't.
4. **Dependency edges live in the dashboard's `Needs` column.** Don't loosen a dependency to make progression easier; the edges are load-bearing.
5. **Waivers go in the change log.** If you disagree with a dependency, record the waiver — don't delete the edge.
6. **Estimates are relative weights, not deadlines.** Don't "fix" a week count unless it's genuinely wrong.
7. **Spelling:** match the surrounding text. The docs currently mix British spellings ("programme") with American ("optimized") — don't reform either way.

## What's out of scope

- General programming curriculum, HPC, GPU, Python, or web topics — the track stays in low-level systems
- A redesign of the progression or capstone — the capstone is the point
- Infrastructure (CI, docs site, tooling) — until there is a lab to validate, infrastructure is premature
- Arguments about whether the project should exist, be public, or take a different shape

## Responses

This is a single-author project. Response times are best-effort and may be weeks. A PR is not a promise to review quickly; an issue is not a promise to act.

## License

By contributing, you agree your contribution is licensed under the project's
licenses: [MIT](LICENSE) for code and [CC BY 4.0](LICENSE-docs) for written
content. See the README's License section for which files fall under which.
