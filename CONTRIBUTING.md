# Contributing

Wireframe is a single-author curriculum under active development. Corrections, technical reviews and verifiable improvements are welcome.

Contributions should improve the accuracy, clarity, consistency or educational quality of the programme without introducing unapproved curriculum requirements.

The project maintainer retains responsibility for reviewing contributions and approving changes.

## Before You Contribute

Read the documents relevant to your proposed change.

| Document | Governs |
|---|---|
| [README](README.md) | Project overview, scope and programme structure |
| [Course specification](COURSE.md) | Programme objectives, module order, dependencies, deliverables and progression |
| [Laboratory specification](LABORATORY.md) | Tooling, environments, safety and technical validation |
| [Foundation Pathway](module-00/index.md) | Entry competencies, learning requirements and progression |
| [Foundation assessment](module-00/assessment.md) | Assessment criteria, project acceptance tests and evidence requirements |
| Individual module specifications | Module-specific learning outcomes, prerequisites, practical work, deliverables and exit criteria |
| [Development TODO](TODO.md) | Outstanding project work and development sequence |
| [Tool versions](tooling/versions.env) | Exact laboratory tool version pins |

Understand which document controls the subject before proposing a change.

## Contribution Scope

Useful contributions include:

- Correcting factual, technical or grammatical errors.
- Identifying broken links and outdated references.
- Improving technical explanations and documentation clarity.
- Identifying inconsistencies between programme documents.
- Reviewing learning outcomes, practical exercises and assessment criteria.
- Identifying missing prerequisites or dependencies.
- Improving the precision and reproducibility of technical instructions.
- Providing evidence-based recommendations for curriculum improvements.

Contributions should address an identifiable problem or provide a verifiable improvement.

Avoid changes that:

- Expand the programme beyond its approved scope.
- Introduce new curriculum requirements without approval.
- Duplicate information already governed by another document.
- Replace established technical decisions without supporting evidence.
- Introduce dependencies without an identified requirement.
- Present proposed functionality as implemented or validated.

## Programme Governance

The following authority boundaries apply to all contributions:

1. `COURSE.md` governs programme objectives, module order, dependencies, deliverables and progression.
2. `module-00/index.md` governs foundation requirements.
3. `module-00/assessment.md` governs foundation assessment criteria and project acceptance tests.
4. Individual module specifications govern their respective learning outcomes, prerequisites, practical work, deliverables and exit criteria.
5. `LABORATORY.md` governs laboratory tooling, execution environments, safety and technical validation.
6. `TODO.md` tracks development work and does not introduce additional curriculum requirements.

A supporting document must not override the document that governs its subject.

Changes affecting programme outcomes, module dependencies, progression requirements, assessment conditions or competency criteria require explicit maintainer review.

Update the relevant authority document when an approved decision changes. Update dependent documents only where necessary.

## Documentation Standards

All documentation contributions must follow these standards:

- Use clear, concise and technically accurate language.
- Use descriptive headings and maintain a logical heading hierarchy.
- Use Markdown supported by the project's documentation tooling.
- Prefer relative links for files within the repository.
- Use authoritative sources for external technical references.
- Verify external links before submitting them.
- Use fenced code blocks with an appropriate language identifier.
- Use tables when they improve the presentation of structured information.
- Define technical terms when their meaning may not be clear to the intended audience.
- Avoid repeating requirements already defined in an authoritative document.
- Keep examples consistent with the approved toolchain and programme scope.

Technical claims must be supported by reliable documentation, reproducible results or clearly identified evidence.

Do not introduce unverified version numbers, unsupported capabilities or speculative compatibility claims.

## Technical Contributions

Technical changes must respect the laboratory specification and version policy.

Before proposing changes involving tools, environments or dependencies:

1. Read `LABORATORY.md`.
2. Check the relevant entries in `tooling/versions.env`.
3. Confirm the proposed tool or capability is within the programme scope.
4. Identify affected exercises, dependencies and validation requirements.
5. Provide evidence supporting the proposed change.

Use exact tool versions where the laboratory specification requires version pins.

Do not silently replace pinned versions, introduce development releases or assume compatibility without verification.

A documented capability is not necessarily implemented. A selected version does not establish that an exercise, tool or environment has passed validation.

The laboratory baseline must remain marked `UNTESTED` until its applicable acceptance requirements have been completed successfully.

## Curriculum Contributions

Curriculum changes require particular care because module specifications depend on the programme structure.

When proposing changes to a module, consider:

- Programme outcome alignment.
- Learning outcome clarity and measurability.
- Prerequisite completeness.
- Technical scope and content accuracy.
- Practical exercise coverage.
- Required deliverables and evidence.
- Objective acceptance criteria.
- Exit criteria.
- Module dependencies.
- Estimated learner workload.

Learning outcomes should be demonstrable through practical work and assessable evidence.

Practical exercises must support the stated learning outcomes. Assessment criteria must describe observable conditions rather than subjective impressions.

Do not introduce new assessment requirements through laboratory instructions or supporting documentation.

Changes to the approved programme scope require maintainer review before they are incorporated into module specifications.

## Validation

Contributors must validate the changes they can reasonably verify.

Before submitting a contribution:

- Review the complete modified document.
- Check internal links and relevant external references.
- Check Markdown structure and formatting.
- Verify technical examples against the documented toolchain.
- Review affected documents for contradictions or duplicated requirements.
- Run applicable validation tools when they are available.
- Record validation commands, results and outstanding limitations.

Do not claim that a check passed unless it was actually executed successfully.

### Current implementation status

Wireframe is under active development.

The laboratory scripts and execution environments are not yet implemented. Automated repository validation and continuous integration are deferred.

Consequently:

- Do not assume documented scripts or commands already exist.
- Do not describe planned automation as operational.
- Do not claim that continuous integration has validated a contribution.
- Report manual checks and their results accurately.
- Identify checks that could not be performed.

The absence of automated validation does not remove the requirement to review technical accuracy and documentation quality.

## Submitting a Contribution

Use a focused issue or pull request to propose a change.

A useful proposal should explain:

1. **Problem:** What is incorrect, missing, unclear or inconsistent?
2. **Reason:** Why does the change matter?
3. **Scope:** Which documents, modules or technical requirements are affected?
4. **Solution:** What change do you recommend?
5. **Evidence:** Which authoritative references, tests or observations support it?
6. **Validation:** What checks were performed, and what remains unverified?

Keep unrelated changes separate.

For documentation changes, identify the affected files and explain any consequences for dependent documents.

For technical changes, include the relevant commands, tool versions, environment details and observed results.

For curriculum changes, explain the effect on learning outcomes, prerequisites, practical work, assessment evidence, progression and workload where applicable.

## Review and Acceptance

Every contribution is subject to maintainer review.

Review considers:

- Alignment with programme scope and governance.
- Technical correctness and supporting evidence.
- Educational value and assessment suitability.
- Consistency with existing decisions.
- Documentation quality.
- Validation completeness.
- Impact on dependent documents and exercises.

The maintainer may request clarification, additional evidence, revisions or changes to the proposed scope.

A submitted contribution is not an approved programme decision. Changes to authoritative requirements take effect only after maintainer approval and incorporation into the relevant governing documents.

## Development Priorities

Contributions should respect the development sequence recorded in [TODO.md](TODO.md).

Module specifications are developed incrementally. The module structure and requirements should be reviewed before subsequent modules depend on them.

Avoid implementing laboratory automation, assessment infrastructure or other supporting systems ahead of their documented requirements and approved development milestones.

## Technical References

Use primary sources whenever possible:

- [GitHub documentation](https://docs.github.com/en)
- [C++ reference](https://en.cppreference.com/)
- [ISO C++](https://isocpp.org/)
- [Clang documentation](https://clang.llvm.org/docs/)
- [GNU documentation](https://www.gnu.org/software/)
- [CMake documentation](https://cmake.org/documentation/)
- [Meson documentation](https://mesonbuild.com/)
- [Rust documentation](https://doc.rust-lang.org/)
- [Zig documentation](https://ziglang.org/documentation/)

References should be relevant to the proposed change and appropriate for the pinned tool versions.

---

**Maintainer:** HETFS

**Repository:** [hetfs/wireframe](https://github.com/hetfs/wireframe)
