# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours, 15 hours per week (estimate) |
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

## Programme Outcome Mapping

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

- Basic C++ syntax and program structure.
- Variables, expressions and fundamental types.
- Functions and parameter passing.
- Classes, objects and member functions.
- Constructors and destructors at an introductory level.
- Basic standard-library usage.
- Compiling and running C++23 programs.
- Reading compiler diagnostics and resolving ordinary build errors.
- Basic Git operations and source-code organisation.

M02 assumes that learners can write, compile and execute small C++ programs without requiring instruction on the initial toolchain setup.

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
- Basic exception-safety guarantees.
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

Concurrency and thread-safety guarantees are outside this module.

### 5.7 Non-Owning Views and Container Invalidation

Learners study:

- `std::span`.
- `std::string_view`.
- Non-owning access to contiguous data.
- Underlying storage lifetime requirements.
- Pointer, reference and iterator invalidation.
- `std::vector` capacity and reallocation.
- The relationship between container modifications and borrowed views.

Learners must understand that `std::span` and `std::string_view` do not extend the lifetime of the storage they reference.

A controlled `std::vector` experiment must demonstrate reallocation and its invalidation consequences.

The experiment should:

1. Create a vector and record its capacity.
2. Arrange for its size to equal its capacity.
3. Record that pointers, references and iterators refer to its elements.
4. Perform an insertion that causes reallocation.
5. Explain why pointers, references and iterators to the old elements are invalidated.

Learners must not dereference invalidated pointers, references or iterators.

They should also study the relevant invalidation rules for the container operations used in their practical work rather than assuming every modification invalidates every reference.

### 5.8 Exception Safety

Learners study the three principal exception-safety guarantees:

- **Basic guarantee:** If an operation fails, affected objects remain valid, their invariants are preserved and resources are not leaked. Their observable state may have changed.
- **Strong guarantee:** If an operation fails, it has no observable effect on the relevant program state. The operation either succeeds or leaves the state unchanged.
- **No-throw guarantee:** An operation does not allow exceptions to propagate to its caller.

Learners also study:

- Resource cleanup during exception propagation.
- RAII and exception safety.
- Object invariants after failed operations.
- The relationship between ownership and exception-safe interfaces.
- The use of standard-library facilities to reduce resource-management risks.

Practical exercises must include controlled failures and verify the applicable exception-safety guarantees.

The evidence must distinguish resource cleanup from preservation of observable state. Successful cleanup alone does not establish the strong exception-safety guarantee.

The purpose is to establish reliable resource management, not to build a general-purpose exception-handling framework.

## 6. Practical Work

The practical work develops progressively from object lifetime to complete resource-lifecycle design.

| Practical | Description | Hours |
| --- | --- | ---: |
| P01 | Object Lifetime and Storage Duration | 10 |
| P02 | Pointers, References and Borrowing | 12 |
| P03 | RAII and Exclusive Ownership | 18 |
| P04 | Copy, Move and Special Member Functions | 18 |
| P05 | Shared Ownership, Views and Lifecycle Design | 17 |
| **Total** | | **75** |

### P01: Object Lifetime and Storage Duration

**Objective:** Understand how objects are created, used and destroyed.

Tasks:

- Create examples of automatic and static storage duration.
- Introduce a minimal `thread_local` example.
- Demonstrate dynamic storage duration through standard-library ownership facilities.
- Trace construction and destruction order.
- Explain the distinction between storage duration and object lifetime.
- Identify lifetime errors through code inspection.

Evidence:

- Source files.
- Execution output showing construction and destruction order.
- A short explanation of the storage duration and lifetime of each object.
- Identification of unsafe lifetime relationships without executing undefined behaviour.

### P02: Pointers, References and Borrowing

**Objective:** Understand non-owning access and its relationship to object lifetime.

Tasks:

- Implement functions using references and pointers.
- Compare value, pointer and reference parameter passing.
- Identify nullability and const-correctness requirements.
- Design a small interface that distinguishes ownership from borrowing.
- Review examples containing dangling pointers and references.
- Explain why an object must outlive every non-owning reference to it.

Evidence:

- Source files.
- Interface design notes.
- Ownership and borrowing annotations.
- Code-review notes identifying lifetime risks.

### P03: RAII and Exclusive Ownership

**Objective:** Apply deterministic resource management.

Tasks:

- Implement a small resource-owning type.
- Use constructors and destructors to manage resource acquisition and release.
- Apply RAII to a resource with a clearly observable lifecycle.
- Replace manual ownership with `std::unique_ptr` where appropriate.
- Demonstrate ownership transfer.
- Apply the Rule of Zero where standard-library facilities can manage resources.
- Introduce a controlled failure and verify resource cleanup.
- Demonstrate the basic exception-safety guarantee by verifying that affected objects remain valid, their invariants are preserved and resources are not leaked.

Evidence:

- Source files.
- Resource lifecycle output.
- Ownership explanation.
- Evidence that resources are released when objects leave scope.
- Evidence that object invariants remain valid after the controlled failure.

### P04: Copy, Move and Special Member Functions

**Objective:** Understand and implement appropriate copy and move behaviour.

Tasks:

- Implement a small value type with observable copy operations.
- Demonstrate move construction and move assignment.
- Compare copying with ownership transfer.
- Explain the purpose and effect of `std::move`.
- Apply the Rule of Zero where possible.
- Identify when the Rule of Three or Rule of Five is relevant.
- Document the valid state of moved-from user-defined objects.

Evidence:

- Source files.
- Copy and move operation output.
- Explanation of the relevant special member functions.
- Documentation of object invariants before and after move operations.

### P05: Shared Ownership, Views and Lifecycle Design

**Objective:** Design a small system with explicit ownership and safe non-owning access.

Tasks:

- Design a small resource catalogue using standard-library containers.
- Use `std::unique_ptr` as the default ownership mechanism.
- Introduce a shared-ownership scenario in which two independently managed components require the same resource to remain alive.
- Explain why exclusive ownership alone is insufficient for the shared-ownership scenario.
- Use `std::shared_ptr` to implement the justified shared-ownership relationship.
- Draw an ownership graph showing the resource and its shared owners.
- Use `std::weak_ptr` to observe shared objects without extending their lifetime.
- Demonstrate how `weak_ptr::lock()` behaves while the object is alive and after its lifetime ends.
- Explain how non-owning observation avoids introducing another ownership relationship.
- Use `std::span` or `std::string_view` for non-owning access.
- Demonstrate controlled `std::vector` reallocation and explain invalidation.
- Include a controlled failure that demonstrates the strong exception-safety guarantee by verifying that the relevant observable state remains unchanged.

Evidence:

- Complete source code.
- Ownership graph.
- Explanation of exclusive and shared ownership decisions.
- Evidence that both independently managed components can access the shared resource while it remains alive.
- Evidence of `weak_ptr::lock()` behaviour before and after resource destruction.
- Non-owning view lifetime analysis.
- Container invalidation explanation.
- Exception-safety verification showing that a failed operation leaves the relevant observable state unchanged.
- Build and execution instructions.

The resource catalogue must remain a small teaching project. It must not become a general-purpose memory-management framework.

## 7. Deliverables

Learners must produce the following deliverables:

| ID | Deliverable | Description |
| --- | --- | --- |
| D01 | Object Lifetime Exercises | Examples and explanations covering storage duration, construction and destruction. |
| D02 | Pointer and Borrowing Exercises | Examples demonstrating pointer, reference and borrowing semantics. |
| D03 | RAII Resource Type | A resource-owning type with deterministic cleanup and exclusive ownership. |
| D04 | Copy and Move Exercises | Examples demonstrating copy operations, move operations and special member functions. |
| D05 | Resource Catalogue | A small project demonstrating ownership, smart pointers, non-owning views and container invalidation. |
| D06 | Technical Report | A concise report explaining ownership decisions, lifetime risks, exception safety and verification evidence. |

All deliverables must:

- Compile using the prescribed C++23 toolchain.
- Include the source code required to reproduce the exercises.
- Include clear build and execution instructions.
- Avoid undefined behaviour in executable demonstrations.
- Explain relevant ownership and lifetime assumptions.
- Use standard-library facilities where appropriate.

## 8. Exit Criteria

M02 is complete when the learner can demonstrate the following competencies.

### Object Lifetime

- Explain storage duration and object lifetime.
- Trace object construction and destruction.
- Identify invalid lifetime relationships without executing undefined behaviour.

### Ownership and Borrowing

- Distinguish owning and non-owning interfaces.
- Explain resource ownership and lifetime responsibilities.
- Design interfaces that make ownership expectations clear.

### Resource Management

- Apply RAII to manage resources.
- Prefer the Rule of Zero.
- Use `std::unique_ptr` for exclusive ownership.
- Justify shared ownership when it is genuinely required.
- Use `std::weak_ptr` to avoid ownership cycles or observe an object without extending its lifetime.

### Copy and Move Semantics

- Explain copy and move operations.
- Use `std::move` correctly.
- Implement appropriate special member functions.
- Preserve documented object invariants after move operations.

### Non-Owning Views

- Use `std::span` and `std::string_view` appropriately.
- Explain their lifetime requirements.
- Identify relevant container invalidation rules.

### Exception Safety

- Explain the basic, strong and no-throw guarantees.
- Demonstrate resource cleanup during a controlled failure.
- Verify that object invariants remain valid.
- Demonstrate that a failed operation preserves the relevant observable state when claiming the strong guarantee.

### Submission Quality

- Submit all six required deliverables.
- Provide reproducible build and execution instructions.
- Include sufficient evidence to support the technical explanations.
- Meet the programme's applicable assessment requirements.

Completion of M02 does not authorise progression to M03 until the required assessment and progression approval have been completed.

## 9. References

The following references support the technical content of this module.

### C++ Language and Standard

- [C++23 Working Draft N4950](https://wg21.org/mailing/2023-05/n4950/)
- [C++ Core Guidelines](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines)

N4950 is the C++23 working draft, not the published ISO standard.

### Object Lifetime and Resource Management

- [Object lifetime](https://en.cppreference.com/w/cpp/language/lifetime)
- [RAII](https://en.cppreference.com/w/cpp/language/raii)

### Smart Pointers

- [`std::unique_ptr`](https://en.cppreference.com/w/cpp/memory/unique_ptr)
- [`std::shared_ptr`](https://en.cppreference.com/w/cpp/memory/shared_ptr)
- [`std::weak_ptr`](https://en.cppreference.com/w/cpp/memory/weak_ptr)

### Copy and Move Semantics

- [Move constructors](https://en.cppreference.com/w/cpp/language/move_constructor)

### Non-Owning Views and Containers

- [`std::span`](https://en.cppreference.com/w/cpp/container/span)
- [`std::string_view`](https://en.cppreference.com/w/cpp/string/basic_string_view)
- [`std::vector`](https://en.cppreference.com/w/cpp/container/vector)

## Review Notes

The following items remain subject to review before M02 approval:

- Confirm the practical workload through a learner pilot.
- Review all exercises against the selected C++23 compiler versions.
- Confirm that practical evidence is sufficient for the assessment requirements.
- Verify that the module's scope remains consistent with `COURSE.md` and the programme's progression rules.

This specification does not claim that its practical exercises have been implemented, executed or technically validated.
