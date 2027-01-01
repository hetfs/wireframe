# Contributing

Wireframe is a single-author curriculum under active development. Corrections, technical reviews and verifiable improvements are welcome.

## Before You Start

Read the documents relevant to your proposed contribution.

| Document | Governs |
|---|---|
| [Foundation Pathway](module-00/index.md) | Entry competencies, learning requirements and progression |
| [Foundation Assessment](module-00/assessment.md) | Assessment criteria, project acceptance tests and evidence requirements |
| [Curriculum](COURSE.md) | Core modules, dependencies, stage gates and assessment |
| [Laboratory Specification](LABORATORY.md) | Tools, versions, environments, safety and technical validation |

`README.md` provides an overview. It does not override the requirements defined in the documents above.

The Foundation Pathway and its assessment specification govern foundation learning and entry requirements. The curriculum governs the core programme. The laboratory specification defines technical implementation and validation requirements but cannot override curriculum or assessment requirements.

## Accepted Contributions

- Factual corrections, updated references and broken-link corrections.
- Fixes for incorrect or failing instructions, commands or exercises.
- Dependency and assessment-clarity corrections.
- Tests that expose defects or verify documented behaviour.
- Security, reliability and reproducibility improvements.

Documentation changes are preferred while laboratory tooling remains unimplemented.

## Not Accepted

- Changes to modules, stages, dependencies or stage gates without a demonstrated error.
- Weakened deliverables or assessment requirements.
- Duplicate or competing sources of truth.
- Unrelated tools, languages, services, dependencies or automation.
- Windows or macOS instructions.
- Nightly, preview, release-candidate or unstable tooling.
- Changes to the author's dashboard status, dates or hours.
- Unseen assessment variants or their solutions.
- Cosmetic changes that do not correct a real problem.

## Issues

Open an issue before proposing a larger change.

Use these title prefixes:

| Prefix | Use for |
|---|---|
| `M00:` | Foundation Pathway |
| `M01:` to `M17:` | Core modules |
| `general:` | Cross-cutting concerns |

Example: `M05: outdated TLPI reference`

For environment problems, include:

- Distribution, kernel version (`uname -r`) and CPU architecture.
- Environment: native, container, QEMU TCG or QEMU KVM.
- Tool versions, exact commands and reproduction steps.
- Expected and actual behaviour.
- Complete relevant error output.

Remove passwords, tokens, private keys and other sensitive data before submitting reports.

## Pull Requests

Address one concern per pull request.

Include:

- The problem and proposed correction.
- Affected documents, modules or tools.
- Validation performed and its results.
- Known limitations or unsupported behaviour.

Preserve unrelated content. Follow the repository's established terminology, structure and formatting.

Do not introduce implementation files or claim that planned tooling, tests or capabilities exist when they have not been implemented and verified.

## Validation

Validation requirements depend on the type and scope of the contribution.

### Documentation Changes

For documentation changes:

- Review the complete affected document for consistency and accuracy.
- Check that internal references and relative links point to the intended files.
- Confirm that changes preserve approved curriculum and assessment decisions.
- Report any checks that could not be completed.

### Code and Tooling Changes

For code or tooling changes, follow the applicable requirements in the [laboratory specification](LABORATORY.md).

Include relevant shell syntax checks, manifest checks, builds, success and failure tests, and capability checks when the corresponding facilities are implemented.

### Automated Validation

Automated documentation and repository validation is planned but deferred. Markdown lint, Vale, automated link validation and GitHub Actions are not current contribution acceptance requirements.

Do not report planned checks as completed. Report each performed or attempted check using one of these statuses:

| Status | Meaning |
|---|---|
| **Passed** | The check ran and succeeded |
| **Failed** | The check ran and identified a failure |
| **Skipped** | The check was not run; give the reason |
| **Unsupported** | The environment or tooling cannot perform it; explain the limitation |

Only claim checks that were actually performed.

## Review

Reviews are best-effort and may take several weeks.

A contribution may be accepted, returned for changes, deferred or declined. A response or acceptance is not guaranteed.

## Licensing

- Code, including documentation samples: [MIT](LICENSE).
- Documentation and educational content: [CC BY 4.0](LICENSE-docs).

By contributing, you confirm that you have the right to submit the material and agree to the applicable licences.

Identify third-party material and its licence terms. See [README licensing](README.md#licensing).
