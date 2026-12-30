# Contributing

Wireframe is a single-author curriculum that is being worked through. Corrections and verifiable improvements are welcome. Read the [curriculum](docs/index.md) first.

The 17 modules, 5 stages, stage gates and capstone are fixed during execution. A dependency may change only to correct a demonstrated error.

## Open an issue

Useful reports include:

- factual errors, outdated references and broken links;
- commands or instructions that fail;
- missing or incorrect dependencies;
- exit criteria that cannot be verified consistently.

Title: `<module-id>: <short description>`, for example `M05: outdated TLPI reference`. Use `general:` if no single module applies.

For environment problems, include:

- distribution and release, and `uname -r`;
- relevant compiler and tool versions;
- exact steps;
- expected and actual behavior;
- full error output, with secrets removed.

## Pull requests

Submit one concern per pull request. Keep changes small and documentation-only unless `labs/` exists and its rules allow code.

Pull requests are declined if they:

- change the fixed structure or split the curriculum into multiple files;
- add modules, tools, services, languages or frameworks;
- add Windows or macOS instructions;
- require nightly, development, preview or release-candidate tools, or unstable features;
- add CI, a documentation site or other automation before lab work needs it;
- edit dashboard status, dates or hours for the author's work;
- make cosmetic changes that fix no problem.

## Documentation rules

- `docs/index.md` is the single source of truth. The README only points to it.
- The dashboard holds status, dates, hours and hard dependencies.
- A module is Done only when every deliverable and exit criterion is verified.
- Record approved waivers, with reasons, in the change log.
- Change week estimates only with evidence.
- Use latest stable tool releases and pin their versions.
- Write observable exit criteria.
- Match the surrounding spelling style.

## Review

Reviews are best-effort and may take several weeks. Opening an issue or pull request does not guarantee review or acceptance.

## License

Contributions are licensed under the [MIT License](LICENSE) for code and [CC BY 4.0](LICENSE-docs) for written content. The [README](README.md#license) explains which applies.
