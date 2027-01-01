# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours, 15 per week (estimate) |
| Platform | Linux x86-64 |
| Language | C++23 |
| Prerequisites | Foundation Pathway and M01 |
| Last reviewed | 1 January 2027 |

## Purpose

Develop a rigorous understanding of object lifetime, memory ownership and resource management in modern C++.

Learners progress from basic object lifetime and RAII to explicit ownership models, move semantics, smart pointers and safe interfaces between owning and non-owning objects.

The module establishes the memory-management practices used throughout Wireframe. It emphasises value semantics, deterministic resource release and ownership that can be understood from program interfaces.

## Learning Outcomes

Learners can:

1. Explain the relationship between storage duration, object lifetime, initialization and destruction.
2. Distinguish automatic, static, thread and dynamic storage duration.
3. Explain pointer, reference and value semantics.
4. Identify dangling pointers, dangling references, use-after-lifetime errors and invalidated views.
5. Design interfaces that communicate ownership and borrowing responsibilities.
6. Apply RAII and the Rule of Zero to manage resources.
7. Use `std::unique_ptr` to express exclusive ownership and transfer ownership safely.
8. Use `std::shared_ptr` and `std::weak_ptr` when shared lifetime is required.
9. Explain copy and move operations, value categories and ownership transfer.
10. Design move-aware types with correct special-member functions.
11. Identify container invalidation rules and avoid accessing invalidated elements.
12. Apply exception-safe resource management and verify resource lifecycle behaviour.

| Programme outcome | Learning outcomes |
| --- | --- |
| PO1: Linux software in modern C++ | 1–12 |
| PO3: Memory, concurrency and resource lifecycles | 1–12 |
| PO7: Testing, measurement and documentation | 4–12 |

## Prerequisites

- Completion of the Foundation Pathway (`module-00`).
- A **Competent** decision for all 28 foundation competencies.
- Completion of M01: Toolchain and Build Pipeline.

Learners must already understand:

- C++23 compilation and linking.
- Multi-file C++ projects.
- Functions, classes and constructors.
- References and basic pointer syntax.
- `std::string` and `std::vector`.
- Basic object lifetime and RAII.
- CMake and Ninja build workflows.

Advanced templates, custom allocators, concurrency and operating-system memory management are not prerequisites.

## Scope

**Included:**

- Storage duration and object lifetime.
- Initialization, construction and destruction.
- Values, pointers and references.
- Ownership and borrowing.
- Dynamic allocation and deallocation concepts.
- RAII and deterministic resource management.
- Copy and move semantics.
- Move constructors and move assignment.
- Rule of Zero, Rule of Three and Rule of Five.
- `std::unique_ptr`, `std::shared_ptr` and `std::weak_ptr`.
- Non-owning interfaces using pointers, references, `std::span` and `std::string_view`.
- Container element lifetime and invalidation.
- Exception-safe resource management.
- Memory ownership design and lifecycle testing.

**Excluded:**

- Debugger and sanitizer workflows, covered by M03.
- Advanced template metaprogramming.
- Custom allocators and memory-resource implementations.
- Placement construction and manual storage management.
- Lock-free memory reclamation.
- Thread safety and concurrent ownership, covered by M07.
- Kernel memory management and physical memory management.
- Virtual memory, page tables and page faults, covered by M06.
- Performance profiling and memory benchmarking.
- Operating-system memory allocation internals.

## Technical Content

### Storage Duration and Object Lifetime

Distinguish storage duration from object lifetime.

Cover:

- Storage allocation and object initialization.
- Object lifetime beginning and ending.
- Automatic storage duration.
- Static storage duration.
- Thread storage duration.
- Dynamic storage duration.
- Scope and lifetime differences.
- Construction and destruction order.
- Temporary objects and lifetime extension.
- Subobjects and member lifetimes.
- Object lifetime versus the lifetime of the storage containing it.

Use small programs to record construction and destruction events.

Explain why the terms stack and heap are common implementation descriptions rather than complete definitions of C++ storage duration.

### Values, Pointers and References

Cover:

- Objects and values.
- Lvalues, xvalues and prvalues.
- Pointer declaration and initialization.
- Null pointers and `nullptr`.
- Pointer dereferencing.
- Address-of and indirection operators.
- References and reference binding.
- Const-qualified pointers and references.
- Pointer and reference parameters.
- Pointer arithmetic and its restrictions.
- Array-to-pointer conversion.
- Pointer validity and object lifetime.
- Dangling pointers and references.

Compare interfaces that accept values, references, pointers and owning handles.

Use raw pointers and references as non-owning access mechanisms unless an interface explicitly establishes another contract.

### Ownership and Borrowing

Ownership identifies responsibility for an object's lifetime.

Cover:

- Exclusive ownership.
- Shared ownership.
- Non-owning access.
- Ownership transfer.
- Borrowed references.
- Lifetime dependencies.
- Ownership contracts at function boundaries.
- Returning owned values.
- Returning references and pointers safely.
- Avoiding ambiguous ownership.
- Avoiding ownership cycles.

Use interface declarations to communicate whether a function:

- Receives a value.
- Borrows an object.
- Takes exclusive ownership.
- Shares ownership.
- Returns a new owned object.
- Returns a non-owning view.

A raw pointer or reference does not automatically establish ownership.

### Dynamic Allocation

Cover:

- Dynamic storage duration.
- Allocation and object construction.
- Object destruction and storage release.
- `new` and `delete` as low-level language facilities.
- `new[]` and `delete[]` distinctions.
- Allocation failure.
- Memory leaks.
- Double deletion.
- Invalid deletion.
- Ownership loss.
- Why manual allocation creates additional lifecycle responsibilities.

Compare manual allocation with standard-library ownership facilities.

Use direct `new` and `delete` only in controlled comparison exercises. Production practicals must use appropriate standard-library resource-management facilities.

### RAII and the Rule of Zero

Resource Acquisition Is Initialization (RAII) connects resource ownership to object lifetime.

Cover:

- Resource acquisition during construction.
- Resource release during destruction.
- Deterministic cleanup.
- Constructor failure and cleanup.
- Scope-based resource management.
- Standard-library resource-owning types.
- Composition of resource-owning members.
- Rule of Zero.
- Resource ownership versus resource access.

Prefer standard-library types that already manage their resources.

Use `std::string`, `std::vector` and smart pointers rather than introducing manual memory management where an existing type provides the required behaviour.

### Exclusive Ownership: std::unique_ptr

Cover:

- `std::unique_ptr<T>`.
- `std::make_unique`.
- Empty and non-empty ownership.
- Exclusive ownership.
- Move construction and move assignment.
- Ownership transfer using `std::move`.
- Returning `std::unique_ptr` from functions.
- Passing exclusive ownership into functions.
- `reset`, `release` and `get`.
- Custom deleter concepts.
- Ownership of dynamically allocated objects.
- `std::unique_ptr` with standard containers.

Explain the differences between:

- `get()`: access to the managed pointer without transferring ownership.
- `release()`: relinquishes ownership and returns the pointer.
- `reset()`: replaces or releases the managed object.

Do not use `release()` as a routine ownership-management technique. Any released resource must have an explicit and correct receiving owner.

Prefer `std::make_unique` over direct allocation.

### Shared Ownership: std::shared_ptr and std::weak_ptr

Shared ownership is appropriate only when multiple independent owners genuinely need to extend an object's lifetime.

Cover:

- `std::shared_ptr`.
- `std::make_shared`.
- Shared ownership.
- Reference-counted lifetime.
- Copying and moving shared pointers.
- Ownership count and lifetime.
- `std::weak_ptr`.
- `lock()` and expired references.
- Ownership cycles.
- Breaking cycles with `std::weak_ptr`.
- Cost and design implications of shared ownership.

Compare exclusive and shared ownership.

Prefer `std::unique_ptr` unless the design requires multiple owners.

Do not use reference counts as a substitute for a clear ownership model.

Do not introduce concurrent access or thread-safety guarantees in this module.

### Copy Semantics and Move Semantics

Cover:

- Copy construction.
- Copy assignment.
- Move construction.
- Move assignment.
- Destruction.
- Value categories.
- Lvalue and rvalue references.
- `std::move`.
- Moved-from object states.
- Ownership transfer.
- Copying versus moving standard-library types.
- Move-aware containers.
- Return-value optimisation and copy elision.

Explain that `std::move` is a cast that enables move operations when the relevant operation is available. It does not move an object by itself.

Use practical examples to compare copying and moving `std::string`, `std::vector` and `std::unique_ptr`.

A moved-from object must remain valid for the operations guaranteed by its type. Do not assume that it retains its previous value.

### Special Member Functions

Cover:

- Default constructor.
- Destructor.
- Copy constructor.
- Copy assignment operator.
- Move constructor.
- Move assignment operator.
- Compiler-generated special members.
- Deleted special members.
- Defaulted special members.
- Rule of Zero.
- Rule of Three.
- Rule of Five.

Apply the following design preference:

1. Use the Rule of Zero whenever standard-library members can manage the resources.
2. Implement special-member functions only when the type has a genuine resource-management responsibility.
3. If implementing resource ownership manually, define and test the required copy and move behaviour explicitly.

Do not implement all five special-member functions merely to demonstrate syntax.

### Non-Owning Views and Lifetime Safety

Non-owning types provide access to existing objects without extending their lifetime.

Cover:

- References as non-owning access.
- Raw pointers as non-owning access.
- `std::span`.
- `std::string_view`.
- Lifetime dependencies.
- Temporary lifetime hazards.
- Returning views from functions.
- Views into containers.
- Container reallocation.
- Iterator invalidation.
- Reference invalidation.
- Pointer invalidation.

Explain that a view does not own or extend the lifetime of the underlying object.

Identify when modifications to a container can invalidate pointers, references, iterators and views.

Use explicit examples to demonstrate safe and unsafe lifetime relationships.

### Exception Safety and Resource Management

Cover:

- Resource cleanup during normal scope exit.
- Cleanup during exception propagation.
- Constructor failure.
- Destructors and non-throwing cleanup.
- RAII and exception safety.
- Resource ownership during assignment.
- Basic exception-safety guarantee.
- Strong exception-safety guarantee.
- No-throw guarantee.
- Avoiding partially updated ownership state.

Use standard-library resource managers to maintain valid ownership when operations fail.

Do not introduce advanced exception-handling frameworks or custom allocation systems.

## Practical Work

All practicals are mandatory.

Use one evolving C++23 project to apply the concepts. The project should model a small resource catalogue with records, owned objects, non-owning views and explicit lifecycle rules.

### P01: Object Lifetime and Storage Duration (10 hours)

Create small programs that expose object construction, destruction and lifetime boundaries.

Investigate automatic, static, thread and dynamic storage duration.

- [ ] Record construction and destruction order for local objects.
- [ ] Demonstrate object lifetime across nested scopes.
- [ ] Compare object lifetime with storage duration.
- [ ] Demonstrate temporary object lifetime and reference binding.
- [ ] Identify dangling references in controlled examples.
- [ ] Explain the observed behaviour using C++ object lifetime rules.

### P02: Pointers, References and Borrowing (12 hours)

Implement functions that accept values, references, pointers and non-owning views.

- [ ] Demonstrate pointer initialization, dereferencing and null handling.
- [ ] Compare value, pointer and reference interfaces.
- [ ] Identify ownership and borrowing responsibilities in function signatures.
- [ ] Implement safe functions that return values and non-owning references.
- [ ] Demonstrate a dangling pointer or reference in a controlled example.
- [ ] Use `std::span` and `std::string_view` for non-owning access.
- [ ] Identify lifetime hazards when returning or retaining views.
- [ ] Explain the ownership contract of each implemented interface.

### P03: RAII and Exclusive Ownership (18 hours)

Build resource-owning components using standard-library types and `std::unique_ptr`.

- [ ] Implement a resource catalogue using `std::vector` and `std::string`.
- [ ] Replace manual dynamic ownership with `std::unique_ptr` where exclusive ownership is required.
- [ ] Construct objects with `std::make_unique`.
- [ ] Transfer ownership into and out of functions.
- [ ] Demonstrate move construction and move assignment of unique pointers.
- [ ] Compare `get`, `release` and `reset`.
- [ ] Demonstrate deterministic resource release.
- [ ] Introduce a controlled failure path and verify that resources are still released.
- [ ] Explain why the resulting design follows RAII.

### P04: Copy, Move and Special Member Functions (18 hours)

Design types that support appropriate value and ownership semantics.

- [ ] Demonstrate copy construction and copy assignment.
- [ ] Demonstrate move construction and move assignment.
- [ ] Explain the role of `std::move`.
- [ ] Compare copying and moving standard-library types.
- [ ] Implement a type that follows the Rule of Zero.
- [ ] Implement a move-only type using an appropriate owning member.
- [ ] Demonstrate deleted copy operations where copying is invalid.
- [ ] Explain the Rule of Three and Rule of Five.
- [ ] Verify that moved-from objects remain valid for permitted operations.
- [ ] Test ownership transfer and destruction order.

### P05: Shared Ownership, Views and Lifecycle Design (17 hours)

Extend the resource catalogue to demonstrate shared ownership and safe non-owning access.

- [ ] Implement a genuine shared-ownership use case with `std::shared_ptr`.
- [ ] Explain why exclusive ownership is insufficient for that use case.
- [ ] Introduce `std::weak_ptr` where an ownership cycle would otherwise occur.
- [ ] Demonstrate checking and locking a weak reference.
- [ ] Identify and correct an ownership cycle.
- [ ] Use `std::span` and `std::string_view` without extending the underlying object's lifetime.
- [ ] Demonstrate container reallocation and its effect on references, pointers and iterators.
- [ ] Document ownership and borrowing contracts.
- [ ] Test object destruction and resource lifecycle across normal and failure paths.
- [ ] Review the complete project for unnecessary shared ownership and ambiguous lifetime dependencies.

## Deliverables

| ID | Deliverable (source) | Acceptance criteria |
| --- | --- | --- |
| D01 | Object lifetime exercises (P01) | Programs demonstrate storage duration, object construction, destruction and lifetime boundaries. |
| D02 | Pointer and borrowing exercises (P02) | Interfaces distinguish values, ownership and non-owning access. Lifetime hazards are demonstrated and explained. |
| D03 | RAII resource catalogue (P03) | The project uses standard-library resource management and `std::unique_ptr` where exclusive ownership is required. |
| D04 | Copy and move implementation (P04) | Copy and move operations behave as documented. The project uses the Rule of Zero where appropriate. |
| D05 | Shared ownership and view exercises (P05) | Shared ownership is justified, cycles are addressed, and non-owning views have valid lifetimes. |
| D06 | Ownership and lifecycle report (P01–P05) | Documents ownership contracts, object lifetimes, transfer operations, failure paths and resource-release evidence. |

## Outcome Traceability

| Learning outcome | Practical | Evidence |
| --- | --- | --- |
| 1. Storage duration and object lifetime | P01 | D01 |
| 2. Storage duration categories | P01 | D01 |
| 3. Pointer, reference and value semantics | P02 | D02 |
| 4. Lifetime hazards | P01, P02, P05 | D01, D02, D05 |
| 5. Ownership and borrowing interfaces | P02, P05 | D02, D05, D06 |
| 6. RAII and Rule of Zero | P03, P04 | D03, D04 |
| 7. Exclusive ownership | P03 | D03 |
| 8. Shared ownership | P05 | D05 |
| 9. Copy and move semantics | P04 | D04 |
| 10. Move-aware types | P04 | D04 |
| 11. Container invalidation | P05 | D05 |
| 12. Exception-safe resource management | P03, P05 | D03, D05, D06 |

## Exit Criteria

- [ ] All mandatory practicals and deliverable acceptance criteria are met.
- [ ] The learner can explain object lifetime and storage duration.
- [ ] The learner can identify ownership and borrowing responsibilities from an interface.
- [ ] The learner can design and implement RAII-based resource management.
- [ ] The learner can select between exclusive and shared ownership with justification.
- [ ] Copy and move operations behave correctly for the implemented types.
- [ ] Non-owning references and views do not outlive their underlying objects.
- [ ] Container invalidation hazards are identified and handled.
- [ ] Resource release is verified during normal execution and controlled failure paths.
- [ ] The learner can explain the complete project and its ownership decisions independently.
- [ ] No failed or skipped check is recorded as passed.

## Open Items

- Pilot the 75-hour estimate and confirm that 15 hours per week is realistic.
- Validate all examples using the pinned Clang and GCC toolchains.
- Review the practical workload and progression from M01.
- Confirm that the module does not duplicate M03 debugging and sanitizer requirements.
- Review the ownership and lifecycle exercises before approving the specification.

## References

Use documentation corresponding to the pinned C++23 toolchain.

- [WG21 N4950: C++23 working draft](https://wg21.link/N4950)
- [C++ Core Guidelines: Resource management](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines)
- [cppreference: Object lifetime](https://en.cppreference.com/w/cpp/language/lifetime)
- [cppreference: RAII](https://en.cppreference.com/w/cpp/language/raii)
- [cppreference: std::unique_ptr](https://en.cppreference.com/w/cpp/memory/unique_ptr)
- [cppreference: std::shared_ptr](https://en.cppreference.com/w/cpp/memory/shared_ptr)
- [cppreference: std::weak_ptr](https://en.cppreference.com/w/cpp/memory/weak_ptr)
- [cppreference: Move constructors](https://en.cppreference.com/w/cpp/language/move_constructor)
- [cppreference: std::span](https://en.cppreference.com/w/cpp/container/span)
- [cppreference: std::string_view](https://en.cppreference.com/w/cpp/string/basic_string_view)
- [cppreference: std::vector invalidation](https://en.cppreference.com/w/cpp/container/vector)
