# Contributing

Wireframe is a single-author curriculum under active development. Corrections, technical reviews, and verifiable improvements are welcome.

Read the [curriculum](docs/index.md) and [laboratory specification](docs/laboratory.md) before proposing changes.

The programme has 17 modules, 5 stages, defined dependencies, stage gates, and a capstone. These remain fixed during execution unless a demonstrated technical or factual error requires a reviewed correction.

## 1. Contribution scope

Accepted contributions include:

- Factual corrections and updated technical references.
- Fixes for broken links and incorrect instructions.
- Reproducible fixes for commands or laboratory exercises.
- Corrections to dependency requirements.
- Improvements to assessment clarity and verifiability.
- Tests that demonstrate an existing defect or verify documented behaviour.
- Security and reliability improvements within the established programme scope.

Contributions must preserve the programme's technical direction and learning objectives.

## 2. Open an issue

Use an issue to report a problem before proposing a larger change.

Useful reports include:

- Factual errors, outdated references, and broken links.
- Commands or instructions that fail.
- Missing, incorrect, or incompatible dependencies.
- Laboratory environment problems.
- Exit criteria that cannot be verified consistently.
- Security, reliability, or reproducibility defects.

Use this title format:

`<module-id>: <short description>`

Example:

`M05: outdated TLPI reference`

Use `general:` when the issue does not apply to one specific module.

### 2.1 Environment reports

For environment-related problems, include:

- Linux distribution and release.
- Kernel version from `uname -r`.
- CPU architecture.
- Relevant compiler and tool versions.
- Exact commands and reproduction steps.
- Expected behaviour.
- Actual behaviour.
- Complete error output, with credentials and secrets removed.

For laboratory infrastructure problems, also identify the execution environment:

- Native Linux.
- Container.
- QEMU with TCG.
- QEMU with KVM.

Do not include passwords, access tokens, private keys, or other sensitive information.

## 3. Pull requests

Submit one concern per pull request.

Keep changes focused, independently reviewable, and limited to the established project scope.

Documentation-only changes are preferred while laboratory implementation is incomplete. Code contributions are appropriate when the corresponding laboratory structure and implementation rules exist.

Every pull request must:

- Explain the problem being addressed.
- Describe the proposed correction.
- Identify affected documents, modules, or tools.
- Include relevant validation evidence.
- Document any limitations or unsupported behaviour.
- Preserve unrelated content and existing decisions.

### 3.1 Changes outside the accepted scope

Pull requests are declined if they:

- Change the fixed programme structure without an approved correction.
- Split the curriculum into multiple files or create competing sources of truth.
- Add modules or change stage gates without a demonstrated error.
- Introduce unrelated tools, services, languages, or frameworks.
- Add Windows or macOS instructions.
- Require nightly, development, preview, release-candidate, or unstable tools.
- Introduce unnecessary runtime or infrastructure dependencies.
- Add CI, a documentation site, or automation unrelated to an established milestone.
- Change the author's dashboard status, dates, or recorded hours.
- Weaken module deliverables or assessment requirements.
- Make cosmetic changes that do not address a real problem.

A technically necessary correction is not automatically out of scope. Explain the defect and provide evidence.

## 4. Documentation rules

- `docs/index.md` is the single source of truth for the curriculum.
- `README.md` provides an overview and links to authoritative documentation.
- `docs/laboratory.md` defines laboratory architecture, tooling, versions, environments, and validation requirements.
- The curriculum dashboard records module status, dates, hours, and dependencies.
- A module is **Done** only when every deliverable and exit criterion is verified.
- Complete stage gates before proceeding to the next stage.
- Record approved waivers and scope changes, including their reasons, in the change log.
- Change duration estimates only when supported by evidence.
- Use stable tool releases and pin exact versions.
- Do not introduce older releases as silent compatibility substitutes.
- Write observable, reproducible exit criteria.
- Document unsupported capabilities and skipped tests with reasons.
- A skipped test must never be reported as passed.
- Match the existing spelling, terminology, formatting, and Markdown conventions.

## 5. Code and laboratory rules

Code contributions must follow the laboratory specification.

### 5.1 General requirements

- Use the established language and toolchain requirements.
- Avoid unnecessary dependencies.
- Validate inputs and handle errors explicitly.
- Include relevant tests.
- Make scripts safe to repeat where applicable.
- Avoid destructive operations and unrelated host modifications.
- Document platform and kernel requirements.
- Preserve reproducible build and test procedures.

### 5.2 Tool versions

- Use stable upstream releases.
- Pin exact versions in the approved manifest.
- Verify release integrity where upstream checksums or signatures are available.
- Do not introduce nightly-only or unstable features.
- Document compatibility problems rather than silently downgrading dependencies.
- Review licensing requirements for new dependencies.

### 5.3 Environment safety

Laboratory scripts must not silently:

- Install or upgrade software.
- Modify host kernel parameters.
- Change security policies.
- Load kernel modules.
- Change bootloader configuration.
- Modify unrelated system files.

Operations requiring elevated privileges must be documented and explicitly approved by the operator.

## 6. Validation and testing

Run the checks relevant to the proposed change.

For documentation:

- Markdown lint.
- Vale.
- Link validation.
- Formatting and structure checks.

For laboratory code and infrastructure:

- Shell syntax validation.
- Manifest validation.
- Build checks.
- Relevant automated tests.
- Failure-case tests.
- Environment capability checks where applicable.

A test report must distinguish:

| Result | Meaning |
|---|---|
| Passed | The check executed and met its requirements |
| Failed | The check executed and did not meet its requirements |
| Skipped | The check did not execute; provide a reason |
| Unsupported | The environment cannot provide the required capability |

Do not claim validation that was not performed.

## 7. Review

Reviews are best-effort and may take several weeks.

Opening an issue or pull request does not guarantee review, acceptance, or a response within a specific timeframe.

A contribution may be:

- Accepted.
- Accepted with requested changes.
- Deferred until a relevant implementation milestone.
- Declined when it conflicts with the programme's scope or technical requirements.

Review decisions should consider correctness, reproducibility, maintainability, security, and consistency with the curriculum.

## 8. License

Contributions follow the repository's existing licensing boundary:

- **Code** — [MIT License](LICENSE).
- **Written documentation and educational content** — [Creative Commons Attribution 4.0 International](LICENSE-docs).

Code samples in documentation are licensed under MIT ([LICENSE](LICENSE)); documentation prose is licensed under CC BY 4.0 ([LICENSE-docs](LICENSE-docs)).

Third-party materials remain subject to their original licenses. Contributors must have the right to submit the material and must identify applicable third-party licensing requirements.

By submitting a contribution, you agree that it may be distributed under the applicable repository license.

See the [README licensing section](README.md#licensing) for an overview.
