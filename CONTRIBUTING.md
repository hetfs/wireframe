# Contributing

Wireframe is a single-author curriculum under active development. Corrections, technical reviews and verifiable improvements are welcome.

## Before you start

| Document | Governs |
| --- | --- |
| [Foundation Pathway](module-00/index.md) | Entry readiness |
| [Curriculum](COURSE.md) | Modules, dependencies, stage gates and assessment |
| [Laboratory specification](LABORATORY.md) | Tools, versions, environments, safety and validation |

`README.md` is an overview only.

## Accepted contributions

- Factual corrections, updated references and broken links.
- Fixes for failing instructions, commands or exercises.
- Dependency and assessment-clarity corrections.
- Tests that expose a defect or verify documented behaviour.
- Security, reliability and reproducibility fixes.

Documentation changes are preferred while laboratory tooling is unimplemented.

## Not accepted

- Changes to modules, stages, dependencies or stage gates without a demonstrated error.
- Weakened deliverables or assessment requirements.
- Duplicate or competing sources of truth.
- Unrelated tools, languages, services, dependencies or automation.
- Windows or macOS instructions.
- Nightly, preview, release-candidate or unstable tooling.
- Changes to the author's dashboard status, dates or hours.
- Unseen assessment variants or their solutions.
- Cosmetic changes that fix no real problem.

## Issues

Open an issue before proposing a larger change. Use the title `M05: outdated TLPI reference`, with `M00` for the Foundation Pathway or `general:` for anything else.

For environment problems, include:

- Distribution, kernel (`uname -r`) and CPU architecture.
- Environment: native, container, QEMU TCG or QEMU KVM.
- Tool versions, exact commands and reproduction steps.
- Expected and actual behaviour.
- Full error output.

Remove passwords, tokens, keys and other sensitive data.

## Pull requests

Address one concern per pull request. State:

- The problem and the correction.
- Affected documents, modules or tools.
- Validation performed and its results.
- Limitations or unsupported behaviour.

Preserve unrelated content and match existing terminology and formatting.

## Validation

Code must follow the [laboratory specification](LABORATORY.md). Run the relevant checks:

- **Documentation:** Markdown lint, Vale and link checks.
- **Code:** shell syntax, manifest, build, success and failure tests, capability checks.

Report each check as **Passed**, **Failed**, **Skipped** (with reason) or **Unsupported**. Do not claim checks you did not run.

## Review

Reviews are best-effort and may take several weeks. A contribution may be accepted, returned for changes, deferred or declined. Response and acceptance are not guaranteed.

## Licensing

- Code, including documentation samples: [MIT](LICENSE).
- Documentation and educational content: [CC BY 4.0](LICENSE-docs).

By contributing, you confirm you have the right to submit the material and agree to these licences. Identify any third-party material and its terms. See [README licensing](README.md#licensing).
