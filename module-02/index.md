# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours total learner effort, 15 hours per week (estimate). See Workload interpretation. |
| Platform | Linux x86-64 |
| Language | C++23 |
| Prerequisites | Foundation Pathway and M01 |
| Last reviewed | 1 January 2027 |

## 1. Purpose

M02 develops the ability to reason about object lifetime, resource ownership and memory safety in modern C++.

Learners study how objects are created, used and destroyed, how ownership is represented in interfaces, and how resource management can be expressed through Resource Acquisition Is Initialization (RAII) and standard-library facilities.

The module establishes practical understanding of:

- Storage duration and object lifetime.
- Values, pointers and references.
- Ownership and borrowing.
- Resource Acquisition Is Initialization (RAII).
- Copy and move semantics.
- Exclusive and shared ownership.
- Non-owning views.
- Exception-safe resource management.

The emphasis is on designing predictable resource lifecycles rather than manually managing memory wherever possible.

## 2. Learning Outcomes

By the end of this module, learners should be able to:

1. Explain the relationship between storage duration, object lifetime, initialization and destruction.
2. Distinguish automatic, static, thread and dynamic storage duration.
3. Distinguish value, pointer and reference semantics.
4. Identify dangling pointers, dangling references, use-after-lifetime risks and invalidated views through code inspection and controlled experiments.
5. Design interfaces that communicate ownership and borrowing responsibilities.
6. Apply RAII and the Rule of Zero to manage resources.
7. Use `std::unique_ptr` for exclusive ownership.
8. Use `std::shared_ptr` and `std::weak_ptr` when shared ownership is justified.
9. Explain copy operations, move operations, value categories and ownership transfer.
10. Design move-aware types with appropriate special member functions and documented invariants.
11. Explain container invalidation rules and their effect on pointers, references and iterators.
12. Apply exception-safe resource management and verify that object invariants and resource ownership are preserved when operations fail.

### Programme Outcome Mapping

This table maps M02 learning outcomes to the programme outcomes defined in `COURSE.md`.

| Programme outcome | Learning outcomes | Contribution |
| --- | --- | --- |
| PO1: Design and implement Linux software using modern C++ | 1–12 | Develops object-lifetime reasoning, ownership design, resource management and modern C++ implementation practices. |
| PO3: Manage memory, concurrency and resource lifecycles | 1–12 | Establishes the memory and resource-lifecycle foundations of this outcome through object lifetime, ownership, borrowing, move semantics and deterministic resource management. Concurrency is addressed in later modules. |
| PO7: Test, harden, measure and document production-oriented software | 4, 11, 12 | Develops the ability to identify lifetime risks, reason about container invalidation and verify exception-safe resource management. |

M02 contributes to these programme outcomes through its learning outcomes and practical deliverables. This mapping does not introduce additional assessment requirements. Module completion remains governed by the exit criteria and applicable programme assessment requirements.

## 3. Prerequisites

Learners must complete the Foundation Pathway and M01 before progressing through M02.

Required competencies include:

**Language and toolchain**

- Basic C++ syntax, program structure, variables, expressions and fundamental types.
- Functions and parameter passing, including by-reference and `const`-reference parameters.
- Classes, objects, member functions, constructors and destructors at an introductory level.
- Compiling, linking and running C++23 programs.
- Reading compiler diagnostics and resolving ordinary build errors.
- Basic Git operations and source-code organisation.

**Pointers and references (syntax level)**

- Declaring pointers and references; taking an object's address; dereferencing a pointer; binding a reference to an object.
- Recognising `nullptr`, and `const`-qualified pointers and references.
- Recognising pointer and reference parameters and return types.

**Standard-library containers and strings (use, not invalidation rules)**

- `std::string`: construction, concatenation, comparison, `size()`, indexing and iteration.
- `std::vector<T>`: construction, `push_back`/`emplace_back`, `size()`, `capacity()`, `reserve()`, indexing and iteration.
- Range-based `for` over containers, and basic iterator use: `begin()`, `end()`, dereference and increment.

**Smart pointers (awareness only)**

- Awareness that `std::unique_ptr` and `std::shared_ptr` exist in `<memory>` and are intended to represent ownership.
- Awareness of `std::make_unique` and `std::make_shared`.
- No prior experience of designing ownership models is required.

M02 assumes that learners can write, compile and execute small C++ programs without requiring instruction on the initial toolchain setup.

**Not assumed — taught within M02**

- Ownership and borrowing as design concepts (Section 5.3).
- RAII, Rule of Zero, Rule of Three and Rule of Five (Sections 5.4 and 5.5).
- Move semantics and value categories (Section 5.5).
- `std::weak_ptr`, `std::span` and `std::string_view` (Sections 5.6 and 5.7).
- Container invalidation rules (Section 5.7).
- Exception-safety guarantees (Section 5.8).
- Sanitizers and systematic debugging workflows (M03).

### M02 Toolkit (orientation only)

M02 assumes container fluency, syntax-level familiarity with pointers and references, and awareness of smart pointers. The toolkit is a short orientation for learners who need to refresh these, or who meet the prerequisites nominally but not comfortably. It is not a substitute for instruction and does not duplicate Section 5.

**Contents**

1. **Container refresh.** `std::vector` and `std::string` operations used in M02: construction, `size()`, `capacity()` and iteration. Does not cover invalidation rules; these are taught in Section 5.7.
2. **Pointer and reference syntax refresh.** Declaration, address-of, dereference, binding and `const`-qualification. Does not cover lifetime or ownership; these are taught in Sections 5.2 and 5.3.
3. **Smart-pointer orientation.** What `std::unique_ptr` and `std::shared_ptr` are for, that they live in `<memory>`, and that `std::make_unique` and `std::make_shared` exist. Does not cover ownership design, cycles or `std::weak_ptr`; these are taught in Section 5.6.

**Not in the toolkit**

The following subjects are taught elsewhere in M02 or in later modules:

- Move semantics and value categories (Section 5.5).
- Exception safety (Section 5.8).
- Container invalidation (Section 5.7).
- `std::span` and `std::string_view` (Section 5.7).
- Sanitizers (M03).
- Toolchain and build pipeline (M01).

**Size and budgeting**

Approximately 2 hours, drawn from the reading allocations of P01–P03. The toolkit does not increase the 75-hour module total.

**Assessment**

The toolkit is orientation material and is not separately assessed. Competence is assessed through the practicals and D01–D06.

**Safeguard**

A learner who has completed the prerequisites should not need the toolkit. Its purpose is to close the gap between *has seen* and *is fluent* without turning M02 into a foundation module.

## 4. Scope

### Included

M02 covers:

- Storage duration and object lifetime.
- Object initialization, construction and destruction.
- Automatic, static, thread and dynamic storage duration.
- Values, pointers and references.
- Ownership and borrowing.
- Dynamic allocation and deallocation concepts.
- RAII and deterministic resource release.
- Copy and move semantics.
- Value categories and `std::move`.
- Rule of Zero, Rule of Three and Rule of Five.
- Exclusive ownership with `std::unique_ptr`.
- Shared ownership with `std::shared_ptr`.
- Non-owning observation with `std::weak_ptr`.
- Non-owning views with `std::span` and `std::string_view`.
- Standard-container invalidation.
- Basic, strong and no-throw exception-safety guarantees.
- Resource lifecycle verification.

### Excluded

The following subjects belong to later modules or separate learning pathways:

- Systematic debugging and sanitizer workflows: M03.
- Advanced templates and generic library design.
- Custom allocators and memory-resource frameworks.
- Placement construction and manual storage management.
- Lock-free memory reclamation.
- Thread synchronisation and concurrent ownership: M07.
- Virtual memory, paging and page faults: M06.
- Memory profiling and performance optimisation.
- Kernel memory management.
- Operating-system kernel development.

M02 introduces the reasoning needed to recognise lifetime and ownership defects. It does not require learners to execute undefined behaviour to demonstrate them.

### Workload interpretation

The module's 75-hour workload estimate represents **total learner effort** across the five-week, 15-hours-per-week schedule. It is not practical-only effort, and no additional hours are budgeted for instruction, reading, assessment, revision or D06 report preparation.

The hour allocations in Section 6 are the **budget for each practical**. Each allocation includes, for that practical:

- Reading and study of the relevant technical content.
- Implementation of the practical tasks.
- Verification and production of the required evidence.
- Written explanations and notes that contribute to D01–D05.
- The portion of D06 report preparation that draws on that practical.

D06 is an integrating deliverable and does not have a separate hour allocation. Its preparation is distributed across the practicals that produce the evidence it references. Each practical produces its evidence and supporting notes; the final integration of those notes into the technical report is budgeted within P05 and the earlier practicals' writing allocations.

If instruction is delivered outside M02, for example in the Foundation Pathway or M01, the 75 hours are self-study and practical effort. If instruction is delivered within M02, it is embedded in the practical work and counted within the practical budgets.

All hour figures are estimates and may vary by learner. Submissions are not penalised for exceeding a practical's estimate provided the required evidence is produced.

## 5. Technical Content

### 5.1 Storage Duration and Object Lifetime

Learners study:

- The distinction between storage duration and object lifetime.
- Automatic storage duration.
- Static storage duration.
- Thread storage duration.
- Dynamic storage duration.
- Object initialization and destruction.
- Scope and lifetime relationships.
- Construction and destruction order.
- Lifetime-related programming errors.

A minimal `thread_local` example may be used to explain thread storage duration. The exercise does not introduce concurrent execution or thread synchronisation. Those subjects are reserved for M07.

Learners must understand that an object's lifetime is not necessarily identical to the lifetime of the storage occupied by that object.

### 5.2 Values, Pointers and References

Learners study:

- Objects and values.
- Pointer declarations and initialization.
- Reference declarations and binding.
- Pointer and reference semantics.
- Null pointers.
- Const-qualified pointers and references.
- Address-of and dereference operations.
- Pointer and reference lifetime requirements.
- Borrowing and non-owning access.

Learners must recognise that pointers and references do not automatically own the objects they refer to.

Examples should demonstrate lifetime violations through code inspection, compiler-supported diagnostics where appropriate, or safe experiments that do not access invalid objects.

### 5.3 Ownership and Borrowing

Learners study:

- Ownership as responsibility for resource lifetime.
- Exclusive ownership.
- Shared ownership.
- Borrowed references and pointers.
- Ownership transfer.
- Interface design and ownership contracts.
- Resource lifetime boundaries.
- The relationship between ownership and object destruction.

Learners must be able to identify which component owns a resource, which components borrow it, and what guarantees prevent access after its lifetime ends.

### 5.4 RAII and Resource Management

Learners study:

- Resource Acquisition Is Initialization.
- Constructors and destructors.
- Deterministic resource release.
- Scope-bound resource management.
- The relationship between object lifetime and resource lifetime.
- Standard-library resource-management facilities.
- Rule of Zero.
- Exception safety.

The emphasis is on using existing standard-library abstractions and designing types that manage their resources correctly.

Manual resource management is introduced only to explain the problems that RAII addresses. It is not the preferred implementation approach.

### 5.5 Copy and Move Semantics

Learners study:

- Copy constructors.
- Copy assignment operators.
- Move constructors.
- Move assignment operators.
- Value categories.
- Lvalues and rvalues.
- `std::move`.
- Ownership transfer.
- Rule of Three.
- Rule of Five.
- Rule of Zero.
- Moved-from object states.

Learners must understand that `std::move` is a cast that enables move operations where applicable. It does not itself move an object.

For standard-library types, moved-from objects are generally valid but have unspecified values unless the type documents stronger guarantees.

For user-defined types, move operations must preserve the type's documented invariants and leave the source in a valid state consistent with its interface contract.

### 5.6 Smart Pointers

Learners study:

- `std::unique_ptr`.
- Exclusive ownership and transfer.
- `std::make_unique`.
- `std::shared_ptr`.
- Reference-counted shared ownership.
- `std::make_shared`.
- `std::weak_ptr`.
- Ownership cycles.
- Temporary shared ownership through `weak_ptr::lock()`.

Exclusive ownership is the default design preference.

Shared ownership must be justified by an explicit ownership model. Learners must provide an ownership graph and explain why exclusive ownership is insufficient for the design being considered.

Learners must understand that:

- `std::shared_ptr` keeps an object alive while shared owners remain.
- `std::weak_ptr` observes an object without extending its lifetime.
- `std::weak_ptr` can break ownership cycles.
- `weak_ptr::lock()` obtains temporary shared ownership when the observed object is still alive.
- A failed `weak_ptr::lock()` returns an empty `std::shared_ptr`.

A `std::weak_ptr` does not implement notification, event delivery or change subscription. It provides non-owning observation and a way to check whether an object remains alive.

Concurrency and thread-safety guarantees are outside this module.

#### 5.6.1 Worked Shared-Ownership Scenario

Consider a document-editing application with the following components:

- `Document` represents the resource.
- `EditorView` allows a user to edit the document.
- `SpellChecker` independently processes the same document.
- `DocumentObserver` observes whether the document remains available.

The `EditorView` and `SpellChecker` are independently managed components. Both need the document to remain alive while they use it. Neither component is subordinate to the other, and destroying one must not destroy the document while the other still needs it.

A justified ownership model is:

- `EditorView` holds a `std::shared_ptr<Document>`.
- `SpellChecker` holds a `std::shared_ptr<Document>`.
- `DocumentObserver` holds a `std::weak_ptr<Document>`.

The two components are independent strong owners. The observer does not extend the document's lifetime.

Ownership graph:

```text
EditorView ─────── shared_ptr ───────┐
                                     │
SpellChecker ───── shared_ptr ───────┼────> Document
                                     │
DocumentObserver ─ weak_ptr ─────────┘
