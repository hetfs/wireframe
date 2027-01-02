# Wireframe Development TODO

This document tracks the remaining curriculum specification and programme validation work required to develop the Wireframe core programme.

It is a working task list, not an additional curriculum or assessment authority.

- `COURSE.md` governs programme structure, module sequence, dependencies and progression.
- Individual module specifications define learning outcomes, deliverables and exit criteria.
- `LABORATORY.md` governs tools, environments, safety and technical validation.

## 1. Core Module Specifications

Develop and review the remaining module specifications.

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

Existing specifications:

- M01: `module-01/index.md`
- M02: `module-02/index.md`

M01 and M02 have been developed and reviewed. Their module status remains Proposed pending pilot validation.

Develop and review modules incrementally. Do not create specifications from module titles alone or treat unfinished specifications as approved learning requirements.

## 2. Specification Governance

Verify these requirements consistently across M01–M17.

- [ ] Map each module to one or more outcomes in the Programme Outcomes section of `COURSE.md`.
- [ ] Connect each learning outcome to practical work and evidence.
- [ ] Define objective, verifiable acceptance criteria for every required deliverable.
- [ ] Keep prerequisites and dependencies consistent with the curriculum dashboard.
- [ ] Estimate workload from the actual learning and engineering work, including implementation, debugging, testing and documentation.
- [ ] Distinguish mandatory work from optional exercises.
- [ ] Keep module scope within the approved Wireframe programme.
- [ ] Use stable, maintained technical references and verify links before publication.
- [ ] Avoid duplicating programme governance, laboratory instructions, professional competencies or commercial guidance.

## 3. Programme Decisions and Boundaries

- [ ] Resolve the relationship between Wireframe and the separate Systems Engineering Programme before making integration-related curriculum changes. Record the decision and rationale in `COURSE.md`.

Do not make integration-related curriculum changes until this decision is recorded.

## 4. Programme-Wide Validation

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

## 5. Working Sequence

Continue development in this order:

1. Complete M03 and review its technical depth and specification quality.
2. Develop M04–M07.
3. Develop M08–M11.
4. Develop M12–M15.
5. Develop M16–M17.
6. Complete programme-wide validation.

Do not begin the next module until the current specification has been reviewed and its scope, outcomes, practical work, deliverables and exit criteria are coherent.

---

**Status:** In progress  
**Last reviewed:** 2 January 2027
