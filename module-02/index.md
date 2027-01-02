# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours total learner effort; 15 hours per week (estimate) |
| Platform | Linux x86-64 |
| Language | C++23 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Build system | CMake |
| Build executor | Ninja |
| Prerequisites | Foundation Pathway and M01 |
| Next module | M03 |
| Last revised | 1 January 2027 |

## 1. Purpose

M02 develops the learner's ability to reason about object lifetime, memory ownership and resource management in modern C++.

Learners study how objects are created, used and destroyed, how ownership is transferred or shared, and how to prevent dangling references, resource leaks and invalid memory access.

The module emphasizes deterministic resource management through RAII, standard smart pointers, move semantics and exception-safe design.

## 2. Learning Outcomes

By the end of this module, learners should be able to:

| ID | Learning outcome |
| --- | --- |
| LO1 | Explain C++ storage duration and object lifetime. |
| LO2 | Distinguish pointers, references, ownership and borrowing. |
| LO3 | Identify dangling pointers, dangling references and lifetime errors. |
| LO4 | Apply RAII to manage resources deterministically. |
| LO5 | Apply the Rule of Zero and explain when the Rule of Three or Five is necessary. |
| LO6 | Explain and implement copy and move operations. |
| LO7 | Explain the effect of `noexcept` on move operations and container growth. |
| LO8 | Use `unique_ptr`, `shared_ptr` and `weak_ptr` appropriately. |
| LO9 | Design ownership relationships and identify shared-ownership cycles. |
| LO10 | Explain non-owning views and container invalidation. |
| LO11 | Distinguish the basic, strong and no-throw exception guarantees. |
| LO12 | Produce and explain evidence of safe memory and resource management. |

## 3. Prerequisites

Learners must have completed the Foundation Pathway and M01.

They must be able to:

- Write, compile, link and run basic C++ programs.
- Use functions, classes, constructors and destructors.
- Understand pointer and reference syntax, `nullptr` and `const`.
- Use `std::string` and `std::vector`.
- Use basic iterators, range-based loops, `push_back` and `emplace_back`.
- Inspect vector size and capacity and use `reserve()`.
- Work with the C++ standard library and basic Git workflows.

Prior knowledge of ownership design, RAII, move semantics, smart-pointer ownership relationships and exception guarantees is not required.

A short prerequisite refresh is included in P01–P03. It is part of the 75-hour workload, not additional study time.

## 4. Scope

### Included

- Storage duration and object lifetime.
- Pointers, references and borrowing.
- Ownership and resource management.
- RAII and special member functions.
- Copy and move semantics.
- Smart-pointer ownership.
- Shared-ownership cycles.
- Non-owning views and container invalidation.
- Exception-safety guarantees.

### Excluded

- Advanced concurrency and synchronization.
- Custom allocators and memory-resource frameworks.
- Operating-system memory management internals.
- Kernel development and device drivers.
- Advanced template metaprogramming.
- Comprehensive memory debugging and sanitizer workflows, covered in M03.

## 5. Technical Content

### 5.1 Storage Duration and Object Lifetime

Study automatic, static, thread and dynamic storage duration.

Distinguish an object's storage from its lifetime. Understand construction, destruction, temporary objects, lifetime extension and dangling references.

### 5.2 Pointers, References and Borrowing

Understand pointer and reference semantics, nullability, const qualification, function parameters and return values.

Identify lifetime risks involving references, pointers, temporary objects and lambda reference captures.

### 5.3 Ownership and RAII

Distinguish owning objects from non-owning borrowers.

Apply RAII so resource acquisition and release follow object lifetime. Understand the Rule of Zero, Rule of Three and Rule of Five.

### 5.4 Copy and Move Semantics

Understand copy construction, copy assignment, move construction and move assignment.

Study value categories, `std::move`, moved-from objects and ownership transfer.

Understand why `noexcept` matters when containers relocate elements during growth.

### 5.5 Smart Pointers

Study the ownership responsibilities of:

- `std::unique_ptr`: exclusive ownership.
- `std::shared_ptr`: shared ownership.
- `std::weak_ptr`: non-owning observation of shared ownership.

Understand ownership cycles, `weak_ptr::lock()`, object destruction and control-block lifetime.

### 5.6 Non-Owning Views and Container Invalidation

Understand `std::span` and `std::string_view` as non-owning views.

Study vector reallocation and the invalidation of pointers, references and iterators. Compare vector invalidation with element erasure in `std::list`.

### 5.7 Exception Safety

Understand the three principal exception guarantees:

- **Basic guarantee:** invariants remain valid and resources are not leaked.
- **Strong guarantee:** an operation either succeeds or has no observable effect on the relevant state.
- **No-throw guarantee:** an operation does not allow exceptions to escape.

Apply RAII and operation ordering to implement exception-safe resource management.

## 6. Practical Work

| ID | Practical | Hours | Deliverable |
| --- | --- | ---: | --- |
| P01 | Object Lifetime and Storage Duration | 10 | D01 |
| P02 | Pointers, References and Borrowing | 12 | D02 |
| P03 | RAII and Exclusive Ownership | 18 | D03 |
| P04 | Copy, Move and Special Member Functions | 18 | D04 |
| P05 | Shared Ownership, Views and Lifecycle Design | 17 | D05 |
| | **Total** | **75** | |

### P01: Object Lifetime and Storage Duration

Demonstrate automatic, static, thread-local and dynamic storage duration, including object construction and destruction.

### P02: Pointers, References and Borrowing

Implement pointer and reference examples. Identify unsafe borrowing and explain lifetime requirements.

### P03: RAII and Exclusive Ownership

Implement resource management using RAII and `std::unique_ptr`.

Demonstrate the basic and strong exception guarantees through a controlled failure scenario.

### P04: Copy, Move and Special Member Functions

Implement and compare copy and move operations.

Demonstrate vector growth with potentially throwing and `noexcept` move constructors. Record observed copy and move behaviour without assuming universal operation counts or capacity growth.

Explain why a container may prefer copying over a potentially throwing move when copying is available, and why a throwing move without a copy operation can affect the strong exception guarantee.

### P05: Shared Ownership, Views and Lifecycle Design

Complete three experiments:

- Demonstrate a shared document lifecycle with independent strong owners and a weak observer.
- Demonstrate a strong-ownership cycle and correct it using `weak_ptr`.
- Demonstrate vector reallocation and `std::list` erasure invalidation.

## 7. Deliverables and Evidence

The module produces six deliverables:

| ID | Deliverable | Required evidence |
| --- | --- | --- |
| D01 | Object lifetime study | Source files, execution logs and written analysis |
| D02 | Pointer and borrowing study | Source files, execution logs and written analysis |
| D03 | RAII and exception-safety implementation | Source files, execution logs and written analysis |
| D04 | Copy and move study | Source files, execution logs and written analysis |
| D05 | Ownership and lifecycle study | Source files, execution logs, ownership diagrams and written analysis |
| D06 | M02 technical report | Consolidated technical explanations and practical evidence |

Execution logs must include the build command, run command and captured output.

Written analysis must explain relevant observations, design decisions and ownership or lifetime implications.

D06 consolidates evidence from P01–P05. It does not introduce a separate workload allocation.

### 7.1 D06 Acceptance Criteria

The technical report must:

1. Explain storage duration and object lifetime.
2. Distinguish ownership from borrowing.
3. Explain RAII and deterministic resource release.
4. Demonstrate correct copy and move behaviour.
5. Explain the role of `noexcept` in container growth.
6. Justify the use of exclusive and shared ownership.
7. Explain how a `weak_ptr` relationship can break a strong-ownership cycle.
8. Identify non-owning view and container invalidation risks.
9. Distinguish the three exception-safety guarantees.
10. Include relevant practical evidence from D01–D05.
11. Present technically correct explanations consistent with the submitted source and execution evidence.

Unsupported claims, missing required evidence, unexplained incorrect observations or unsafe ownership designs are grounds for rejection.

## 8. Exit Criteria

A learner completes M02 when they:

- Demonstrate all twelve learning outcomes.
- Submit D01–D06.
- Provide reproducible source files and execution evidence.
- Explain object lifetime, ownership and borrowing correctly.
- Implement RAII-based resource management.
- Demonstrate appropriate copy and move semantics.
- Design valid smart-pointer ownership relationships.
- Identify dangling references and container invalidation risks.
- Demonstrate an understanding of exception-safety guarantees.
- Meet all D06 acceptance criteria.

Completion requires demonstrated understanding and evidence, not merely submission of source files.

## 9. Pilot Validation

M02 remains Proposed until its workload, technical content and assessment approach have been evaluated through a pilot.

The pilot must evaluate:

| Area | Validation requirement |
| --- | --- |
| Workload | Evaluate the 75-hour estimate and individual practical allocations. |
| Prerequisites | Confirm learners can begin without systematic prerequisite instruction. |
| Technical correctness | Verify examples and expected behaviour using the prescribed toolchain. |
| Assessment | Confirm all learning outcomes and D06 acceptance criteria are assessable. |
| Instructional clarity | Identify unclear requirements and recurring learner difficulties. |

The pilot should preferably include 8–12 learners, with at least five recommended.

Report cohort size alongside workload and assessment results. Small-cohort findings are descriptive evidence, not statistically conclusive estimates. Where the cohort is smaller than five learners, identify the limited sample size as a material limitation.

Where two assessors are available, independently assess D06 against its acceptance criteria. Target at least 80% agreement on applicable acceptance-condition decisions. Record disagreements and review them for ambiguous criteria or inconsistent interpretation.

If independent assessment is not feasible, report agreement as not measured. Do not interpret this limitation as evidence that assessment consistency has been established.

Pilot outcomes:

- **Pass:** Validation criteria are met and the specification is ready for Programme consideration.
- **Pass with observations:** Essential criteria are met, with non-blocking improvements recorded.
- **Revision required:** Significant technical, workload or assessment problems require correction before further approval.

A successful pilot supports retaining the 75-hour estimate for Programme consideration. It does not make the estimate permanent or automatically change the module's Proposed status. Programme approval remains a separate decision.

## Revision Record

| Date | Changes |
| --- | --- |
| 2027-01-01 | Consolidated M02 module specification, technical scope, practical work, deliverables and pilot criteria. |
