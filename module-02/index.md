# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours total learner effort, 15 hours per week (estimate). See Workload interpretation. |
| Platform | Linux x86-64 |
| Language | C++23 |
| Primary compiler | Clang |
| Compatibility compiler | GCC |
| Build system | CMake |
| Build executor | Ninja |
| Prerequisites | Foundation Pathway and M01 |
| Last reviewed | 1 January 2027 |

## 1. Purpose

M02 develops the ability to reason about object lifetime, resource ownership and memory safety in modern C++.

Learners study how objects are created, used and destroyed, how ownership is represented in interfaces, and how resource management can be expressed through Resource Acquisition Is Initialization (RAII) and standard-library facilities.

The module establishes practical understanding of:

- Storage duration and object lifetime.
- Values, pointers and references.
- Ownership and borrowing.
- RAII and deterministic resource release.
- Copy and move semantics.
- Exclusive and shared ownership.
- Non-owning views.
- Container invalidation.
- Exception-safe resource management.

The emphasis is on designing predictable resource lifecycles rather than manually managing memory wherever possible.

The central engineering principle is:

> Every resource must have a clearly defined owner, every non-owning access must respect the owner's lifetime, and every operation must preserve the invariants required by its contract.

Learners must explain ownership decisions, reason about lifetime boundaries, predict invalidation behaviour and provide evidence for resource-management claims.

M02 uses C++23 and the standard library. It does not require operating-system kernel development, custom allocators or manual storage-management techniques.

## 2. Learning Outcomes

By the end of M02, learners should be able to:

| ID | Learning outcome |
| --- | --- |
| LO1 | Explain the distinction between storage duration, object lifetime and resource lifetime, and identify the four C++ storage durations. |
| LO2 | Identify object lifetime boundaries and explain the consequences of accessing an object outside its lifetime. |
| LO3 | Explain the semantics and appropriate use of values, pointers and references, including their differences in nullability, binding and ownership. |
| LO4 | Distinguish owning and non-owning relationships and design interfaces that make ownership and borrowing expectations explicit. |
| LO5 | Apply RAII and the Rule of Zero to manage resources safely and avoid unnecessary manual cleanup. |
| LO6 | Implement and analyse resource-owning types using appropriate constructors, destructors and copy-control decisions. |
| LO7 | Explain and apply copy and move semantics, including the effect of moved-from states and the role of `std::move`. |
| LO8 | Select and justify `std::unique_ptr`, `std::shared_ptr` and `std::weak_ptr` according to an explicit ownership model. |
| LO9 | Predict whether an operation involving `std::move` will use a move or copy operation, and explain why `std::move` itself does not move an object. |
| LO10 | Explain how a potentially throwing move constructor affects `std::vector` reallocation and how `noexcept` can influence the standard library's choice between copying and moving existing elements. |
| LO11 | Identify non-owning views and explain their lifetime requirements and the invalidation rules relevant to their use. |
| LO12 | Distinguish the basic, strong and no-throw exception guarantees and provide evidence that an operation satisfies its stated guarantee. |

### Programme Outcome Mapping

M02 contributes to the programme outcomes defined in `COURSE.md`.

| Programme outcome | Learning outcomes | Contribution |
| --- | --- | --- |
| PO1: Design and implement Linux software using modern C++ | LO1–LO12 | Develops object-lifetime reasoning, ownership design, resource management and modern C++ implementation practices. |
| PO3: Manage memory, concurrency and resource lifecycles | LO1–LO12 | Establishes the memory and resource-lifecycle foundations through object lifetime, ownership, borrowing, move semantics and deterministic resource management. Concurrency is addressed in later modules. |
| PO7: Test, harden, measure and document production-oriented software | LO2, LO4, LO11, LO12 | Develops the ability to identify lifetime risks, reason about container invalidation and verify exception-safe resource management. |

This mapping does not introduce additional assessment requirements. Module completion remains governed by the M02 deliverables and exit criteria.

## 3. Prerequisites

Learners must complete the Foundation Pathway and M01 before starting M02.

### Required knowledge

Learners must be able to:

**Language and toolchain**

- Write basic C++ programs using variables, expressions and fundamental types.
- Define and use functions, including parameters passed by reference and by `const` reference.
- Define classes, objects, member functions, constructors and destructors.
- Compile, link and execute C++23 programs.
- Read compiler diagnostics and resolve ordinary build errors.
- Organise source files and perform basic Git operations.

**Pointers and references**

Learners must understand pointer and reference syntax, including:

- Declaring pointers and references.
- Taking an object's address.
- Dereferencing a pointer.
- Binding a reference to an object.
- Recognising `nullptr`.
- Using const-qualified pointers and references.
- Recognising pointer and reference parameters and return types.

This prerequisite is syntax-level familiarity. Ownership design and lifetime reasoning are taught in M02.

**Standard-library containers and strings**

Learners must be able to use standard-library containers and strings without prior knowledge of their invalidation rules.

Required familiarity includes:

- `std::string`: construction, concatenation, comparison, `size()`, indexing and iteration.
- `std::vector<T>`: construction, `push_back()`, `emplace_back()`, `size()`, `capacity()`, `reserve()`, indexing and iteration.
- Range-based `for` loops.
- Basic iterator operations using `begin()`, `end()`, dereference and increment.

**Smart pointers**

Learners must recognise:

- `std::unique_ptr`.
- `std::shared_ptr`.
- The `<memory>` header.
- `std::make_unique`.
- `std::make_shared`.

Prior experience designing smart-pointer ownership models is not required.

### Knowledge taught in M02

The following subjects are not prerequisites:

- Ownership and borrowing as design concepts.
- RAII and deterministic resource release.
- Rule of Zero, Rule of Three and Rule of Five.
- Copy and move semantics.
- Value categories and `std::move`.
- `std::weak_ptr`.
- `std::span` and `std::string_view`.
- Container invalidation rules.
- Exception-safety guarantees.

These subjects are introduced and assessed within M02.

Systematic debugging and sanitizer investigation workflows are covered in M03.

The C++23 toolchain and laboratory environment are established in M01. M02 does not repeat initial toolchain installation or configuration.

### M02 Toolkit (orientation only)

The toolkit provides a short orientation for learners who have encountered the prerequisites but need a refresher.

It is intended to bridge the gap between having seen the required syntax and being comfortable using it.

**Contents**

1. **Container refresh:** Review `std::vector` and `std::string` construction, `size()`, `capacity()` and iteration. Container invalidation rules remain part of Section 5.7.
2. **Pointer and reference refresh:** Review declaration, address-of, dereference, binding and const qualification. Ownership and lifetime remain part of Sections 5.2 and 5.3.
3. **Smart-pointer orientation:** Recognise `std::unique_ptr`, `std::shared_ptr`, `<memory>`, `std::make_unique` and `std::make_shared`. Ownership design, cycles and `std::weak_ptr` remain part of Section 5.6.

**Not included**

The toolkit does not teach:

- Ownership design and borrowing.
- Move semantics and value categories.
- Exception safety.
- Container invalidation.
- `std::span` and `std::string_view`.
- Smart-pointer ownership cycles.
- Sanitizer workflows.
- Toolchain installation and configuration.

These subjects are covered in the relevant M02 sections or later modules.

**Size and workload**

The toolkit requires approximately two hours. This time is drawn from the reading allocations of P01–P03 and does not increase the 75-hour module workload.

**Assessment**

The toolkit is orientation material and is not separately assessed. Competence is assessed through the practicals and D01–D06.

**Safeguard**

Learners who have completed the prerequisites comfortably should not need the toolkit. It must not turn M02 into a replacement foundation module.

## 4. Scope

### Included

M02 covers:

- Storage duration and object lifetime.
- Object initialization, construction and destruction.
- Automatic, static, thread and dynamic storage duration.
- Values, pointers and references.
- Ownership and borrowing.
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
- Resource-lifecycle verification.

### Excluded

The following subjects belong to later modules or separate learning pathways:

- Systematic debugging and sanitizer investigation workflows: M03.
- Virtual memory, paging and page faults: M06.
- Thread synchronisation and concurrent ownership: M07.
- Custom allocators and memory-resource frameworks.
- Placement construction and manual storage management.
- Advanced templates and generic library design.
- Lock-free memory reclamation.
- Memory profiling and performance optimisation.
- Kernel memory management.
- Operating-system kernel development.

M02 develops the reasoning needed to identify lifetime and ownership defects. Learners must not execute undefined behaviour to demonstrate a defect.

### Workload interpretation

The 75-hour estimate represents total learner effort across five weeks, averaging 15 hours per week.

It is not a practical-only allocation.

The estimate includes:

- Reading and independent study.
- Instruction and guided learning where provided.
- Practical implementation.
- Compilation and execution.
- Verification and evidence collection.
- Written analysis.
- Deliverable preparation.
- D06 preparation and final integration.

The hour allocations in Section 6 are the budget for each practical. Each allocation includes the reading, implementation, verification, evidence production and written work associated with that practical.

The practical allocations account for the full 75-hour estimate. No additional hours are allocated for instruction, reading, assessment, revision or D06 preparation.

D06 is an integrating deliverable and has no separate hour allocation. Its preparation is distributed across P01–P05. Each practical produces the evidence and supporting notes required by D06. Final integration is included in P05 and the earlier practical writing allocations.

Where instruction is delivered outside M02, such as in the Foundation Pathway or M01, the 75 hours represent M02 self-study and practical effort. Where instruction is delivered within M02, it is embedded in the practical allocations.

All hour figures are estimates and may vary by learner. Submissions are not penalised for exceeding a practical's estimate when the required evidence is produced.

The pilot in Section 9 evaluates whether the workload estimate is realistic.

## 5. Technical Content

### 5.1 Storage Duration and Object Lifetime

Learners study the distinction between storage duration and object lifetime.

Storage duration describes the storage associated with an object. Object lifetime describes the period during which the object exists as a C++ object and may be used according to the language rules.

The four storage durations are:

| Storage duration | Description |
| --- | --- |
| Automatic | Storage associated with block-scope objects and function parameters, subject to the applicable language rules. |
| Static | Storage associated with objects whose storage lasts for the duration of the program. |
| Thread | Storage associated with objects whose storage lasts for the duration of a thread. |
| Dynamic | Storage obtained through dynamic allocation and released according to the applicable allocation and lifetime rules. |

Learners examine:

- Object initialization.
- Object construction and destruction.
- Scope and lifetime relationships.
- Automatic storage duration.
- Static storage duration.
- Thread storage duration.
- Dynamic storage duration.
- Construction and destruction order.
- Lifetime dependencies.
- Dangling pointers and references.
- Access outside an object's lifetime.
- The difference between storage availability and object lifetime.

Learners must understand that an object's lifetime is not necessarily identical to the lifetime of the storage occupied by that object.

The existence of storage does not automatically mean that an object is alive or that access to it is valid.

A minimal `thread_local` example is sufficient to demonstrate thread storage duration. It does not require concurrent execution or synchronisation. Those subjects are reserved for M07.

Lifetime violations must be demonstrated through code inspection, safe experiments or compiler-supported diagnostics where appropriate. Learners must not deliberately access an object outside its lifetime.

### 5.2 Values, Pointers and References

Learners study the semantics of values, pointers and references and how each affects interface design.

Topics include:

- Value objects and independent object state.
- Pointer declarations and initialization.
- Reference declarations and binding.
- Pointer and reference semantics.
- Pointer nullability.
- Reference binding and reseating limitations.
- Address-of and dereference operations.
- Const-qualified pointers and references.
- Pointer and reference parameters.
- Return-by-value and return-by-reference.
- Borrowed access.
- Dangling returns.
- Temporary objects and lifetime extension.
- Lambda reference captures and their lifetime requirements.

Learners must distinguish access to an object from ownership of that object.

A pointer or reference does not automatically own the object to which it refers. It does not generally extend the referred object's lifetime.

A reference bound to a temporary may benefit from specific lifetime-extension rules. Learners must not assume that every reference or pointer referring to a temporary extends its lifetime.

Examples must demonstrate lifetime risks through code inspection and controlled experiments without executing invalid access.

### 5.3 Ownership and Borrowing

Ownership identifies responsibility for an object's lifetime and the resources associated with it.

Borrowing provides access to an object without transferring ownership.

Learners study:

- Ownership as responsibility for resource lifetime.
- Exclusive ownership.
- Shared ownership.
- Borrowed pointers and references.
- Ownership transfer.
- Interface design and ownership contracts.
- Lifetime dependencies between owners and borrowers.
- Invalid borrowing and dangling access.
- The relationship between ownership and object destruction.
- Ownership graphs.

The default design preference is clear, exclusive ownership.

Shared ownership must be justified by an explicit ownership model. It must not be used merely because multiple components need access to the same object.

Learners must identify:

1. Which component owns an object.
2. Which components borrow it.
3. What keeps the object alive.
4. When the object is destroyed.
5. What prevents borrowers from accessing it after its lifetime ends.

A borrowing interface must make its lifetime requirements clear enough for its callers to use safely.

### 5.4 RAII and Resource Management

Resource Acquisition Is Initialization (RAII) ties resource management to object lifetime.

A resource-owning object acquires its resource during construction and releases it during destruction.

Learners study:

- RAII and deterministic cleanup.
- Constructors and destructors.
- Scope-bound resource management.
- Resource ownership.
- Exception unwinding.
- Standard-library resource-management facilities.
- Rule of Zero.
- Rule of Three.
- Rule of Five.
- Resource-owning class design.
- Exception-safe cleanup.

The preferred design is the Rule of Zero: compose types that already manage their resources so the class does not need custom copy, move or destruction operations.

The Rule of Three and Rule of Five explain the responsibilities that arise when a type directly manages a resource and must define special member functions.

Destructors must not allow exceptions to escape. Resource release during destruction must remain safe during stack unwinding.

Manual resource management is discussed only to explain the problems that RAII addresses. It is not the preferred implementation approach.

Learners must demonstrate resource cleanup during normal scope exit and exception unwinding.

Cleanup evidence alone does not establish that an operation provides the strong exception guarantee.

### 5.5 Copy and Move Semantics

Learners study how C++ objects are copied and moved.

Topics include:

- Copy constructors.
- Copy assignment operators.
- Move constructors.
- Move assignment operators.
- Lvalues and rvalues.
- Value categories.
- `std::move`.
- Ownership transfer.
- Rule of Zero.
- Rule of Three.
- Rule of Five.
- Self-assignment.
- Moved-from object states.
- Documented type invariants.
- Copy and move behaviour in standard containers.

`std::move` is a cast that enables an expression to be treated as an rvalue for overload resolution. It does not itself move an object.

A move operation occurs only when an appropriate operation is selected and executed.

For standard-library types, moved-from objects are generally valid but have unspecified values unless the type documents stronger guarantees.

For user-defined types, move operations must preserve the type's documented invariants and leave the source in a valid state consistent with its interface contract.

Learners must not assume that a moved-from object is empty.

Learners compare copy and move operations using instrumented types and execution logs.

#### 5.5.1 Move construction and `noexcept`

A move constructor should be declared `noexcept` when it can guarantee that it will not throw.

The exception specification matters when standard-library containers relocate existing elements during operations such as `std::vector` reallocation.

When a type is copy-insertable and its move constructor may throw, an implementation can use copying to preserve the strong exception guarantee.

When moving is non-throwing, the implementation can use move construction while preserving that guarantee.

If a type is not copy-insertable and its move constructor may throw, the strong exception guarantee may not be available for vector reallocation.

Learners must distinguish portable guarantees from implementation-dependent observations. They must not assume a particular capacity-growth factor or constructor-call count.

### 5.6 Smart Pointers

Learners use standard smart-pointer types to express ownership.

The relevant types are:

- `std::unique_ptr`.
- `std::shared_ptr`.
- `std::weak_ptr`.

Smart pointers provide ownership semantics and deterministic resource management. They do not remove the need to reason about object lifetime or interface contracts.

#### 5.6.1 Exclusive ownership: `std::unique_ptr`

`std::unique_ptr` represents exclusive ownership.

Learners study:

- `std::unique_ptr<T>`.
- `std::make_unique`.
- Exclusive ownership and transfer.
- Move construction and move assignment.
- The inability to copy a `std::unique_ptr`.
- Scope-based destruction.
- Passing and returning exclusive ownership.
- Ownership boundaries in interfaces.

Exclusive ownership is the default choice when one component is responsible for keeping an object alive.

Ownership transfer must be explicit. After a successful move, the source `std::unique_ptr` no longer owns the transferred object.

#### 5.6.2 Shared ownership: `std::shared_ptr`

`std::shared_ptr` represents shared ownership through a shared control block.

Learners study:

- `std::shared_ptr<T>`.
- `std::make_shared`.
- Reference counting.
- Copying and moving shared pointers.
- Strong ownership relationships.
- Object lifetime while strong owners remain.
- Destruction when the final strong owner is released.
- The design and performance implications of shared ownership.

Shared ownership is appropriate when multiple components independently require responsibility for keeping the same object alive.

It must not be selected merely because multiple components need access to an object. Borrowed references, pointers or views may be more appropriate when another component already owns the object and guarantees its lifetime.

Learners must be able to explain the ownership model and identify every strong owner.

#### 5.6.3 Non-owning observation: `std::weak_ptr`

`std::weak_ptr` observes an object managed by shared ownership without extending the object's lifetime.

Learners study:

- Creating a weak observer from a `std::shared_ptr`.
- `std::weak_ptr<T>`.
- `expired()`.
- `lock()`.
- Temporary shared ownership obtained through a successful `lock()`.
- An empty result when the observed object has expired.
- Breaking strong ownership cycles.

A successful `lock()` returns a `std::shared_ptr` that temporarily participates in ownership. If the object has expired, `lock()` returns an empty `std::shared_ptr`.

`std::weak_ptr` does not implement notification, event delivery or change subscription. It provides non-owning observation and a way to check whether an object remains available.

A weak observer does not keep the managed object alive. However, a weak pointer can keep the shared control block allocated after the managed object's lifetime has ended. With `std::make_shared`, the allocation containing the object and control block may therefore remain allocated until the final weak owner is released. This distinction matters when a large object is observed by long-lived weak pointers.

Learners must understand that:

- `std::shared_ptr` keeps an object alive while strong owners remain.
- `std::weak_ptr` does not extend the managed object's lifetime.
- `std::weak_ptr` can break ownership cycles.
- `weak_ptr::lock()` obtains temporary shared ownership when the observed object is still alive.
- A failed `weak_ptr::lock()` returns an empty `std::shared_ptr`.

Concurrency and thread-safety guarantees are outside this module.

#### 5.6.4 Worked shared-ownership scenario

Consider a document-editing application with four components:

- `Document` represents the resource.
- `EditorView` allows a user to edit the document.
- `SpellChecker` independently processes the same document.
- `DocumentObserver` observes whether the document remains available.

The `EditorView` and `SpellChecker` are independently managed components. Both require the document to remain alive while they use it.

Neither component is subordinate to the other. Destroying one must not destroy the document while the other still requires it.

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
