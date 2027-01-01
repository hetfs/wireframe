# Wireframe Development TODO

This document tracks the remaining curriculum specification work required to develop and validate the Wireframe core programme.

It is a working task list, not an additional curriculum or assessment authority.

- `COURSE.md` governs programme structure, module sequence, dependencies and progression.
- Individual module specifications define learning outcomes, deliverables and exit criteria.
- `LABORATORY.md` governs tools, environments, safety and technical validation.

## 1. Core Module Specifications

Create one authoritative specification for each core module, following the existing `module-00/` naming convention.

- [ ] Establish and approve the standard module specification structure.
- [ ] Develop M01: Toolchain and Build Pipeline.
- [ ] Develop M02: Memory and Ownership in C++.
- [ ] Develop M03: Debugging and Sanitizers.
- [ ] Develop M04: Files, File Descriptors and System Calls.
- [ ] Develop M05: Processes, Signals and Job Control.
- [ ] Develop M06: Virtual Memory and Page Faults.
- [ ] Develop M07: Threads and Atomics.
- [ ] Develop M08: Sockets and TCP.
- [ ] Develop M09: Event Loops with epoll.
- [ ] Develop M10: io_uring.
- [ ] Develop M11: Observability.
- [ ] Develop M12: Rust Ownership and no_std.
- [ ] Develop M13: Rust Async and FFI.
- [ ] Develop M14: Zig.
- [ ] Develop M15: Hardening and Fuzzing.
- [ ] Develop M16: Build the Key-Value Server.
- [ ] Develop M17: Attack, Optimize and Document.

Use this structure:

    module-01/
    └── index.md

    module-02/
    └── index.md

    ...

    module-17/
    └── index.md

Develop and review modules incrementally. Do not create specifications from module titles alone or treat unfinished specifications as approved learning requirements.

## 2. Module Specification Standard

Each module specification should contain only the information needed to define and complete that module.

1. **Purpose:** Why the module exists and its place in the programme.
2. **Learning Outcomes:** What learners should know and be able to do.
3. **Prerequisites:** Required knowledge and completed modules.
4. **Scope:** Topics included and explicit exclusions where needed.
5. **Technical Content:** The concepts and engineering subjects covered.
6. **Practical Work:** Required implementation and investigation activities.
7. **Deliverables:** The work learners must produce.
8. **Exit Criteria:** Verifiable conditions for module completion.
9. **References:** Relevant, authoritative technical and learning resources.

Do not introduce separate assessment documents by default. Create them only when a module has substantial assessment material that cannot be maintained clearly in its main specification.

## 3. Specification Governance

Apply these requirements consistently across M01–M17.

- [ ] Map each module to one or more outcomes in the Programme Outcomes section of `COURSE.md`.
- [ ] Connect each learning outcome to practical work and evidence.
- [ ] Define objective, verifiable acceptance criteria for every required deliverable.
- [ ] Keep prerequisites and dependencies consistent with the curriculum dashboard.
- [ ] Estimate workload from the actual learning and engineering work, including implementation, debugging, testing and documentation.
- [ ] Distinguish mandatory work from optional exercises.
- [ ] Keep module scope within the approved Wireframe programme.
- [ ] Use stable, maintained technical references and verify links before publication.
- [ ] Avoid duplicating programme governance, laboratory instructions, professional competencies or commercial guidance.

## 4. Programme Decisions and Boundaries

- [ ] Resolve the relationship between Wireframe and the separate Systems Engineering Programme before making integration-related curriculum changes. Record the decision and rationale in `COURSE.md`.
- [x] Keep operating-system kernel development outside the Wireframe core programme.
- [x] Keep M12 focused on Rust ownership and `no_std` systems programming without requiring learners to build or boot a kernel.
- [x] Treat kernel development as a separate learning pathway associated with C programming.

These decisions are scope constraints for module development. They do not create additional Wireframe modules or deliverables.

## 5. Programme-Wide Validation

After developing all module specifications:

- [ ] Verify that every dashboard module has a corresponding specification.
- [ ] Check that module outcomes collectively support the programme outcomes.
- [ ] Audit prerequisites, dependencies and stage boundaries.
- [ ] Check that deliverables and exit criteria are specific, testable and non-duplicative.
- [ ] Review technical sequencing and identify missing or repeated content.
- [ ] Reassess module workload estimates against the specified work.
- [ ] Recalculate stage and programme duration totals.
- [ ] Confirm consistency across `COURSE.md`, all module specifications and `LABORATORY.md`.
- [ ] Record unresolved assumptions and decisions rather than presenting them as established requirements.

The 72-week core duration remains a planning baseline until the module specifications and workload assumptions have been reviewed.

## 6. Working Sequence

Complete the work in this order:

1. Approve the module specification standard.
2. Develop M01 and review its technical depth and specification quality.
3. Develop M02–M03.
4. Develop M04–M07.
5. Develop M08–M11.
6. Develop M12–M15.
7. Develop M16–M17.
8. Complete the programme-wide validation.

Do not begin the next module until the current specification has been reviewed and its scope, outcomes, practical work, deliverables and exit criteria are coherent.

---

**Status:** In progress  
**Last reviewed:** 1 January 2027
