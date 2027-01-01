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

## 1. Purpose

Develop the ability to reason about object lifetime, resource ownership and memory safety, and to design predictable resource lifecycles using RAII and the standard library.

## 2. Learning Outcomes

Learners can:

1. Explain storage duration, object lifetime, initialization and destruction.
2. Distinguish automatic, static, thread and dynamic storage duration.
3. Distinguish value, pointer and reference semantics.
4. Identify dangling pointers and references, use-after-lifetime risks and invalidated views.
5. Design interfaces that communicate ownership and borrowing.
6. Apply RAII and the Rule of Zero.
7. Use `std::unique_ptr` for exclusive ownership.
8. Use `std::shared_ptr` and `std::weak_ptr` when shared ownership is justified.
9. Explain copy, move, value categories and ownership transfer.
10. Design move-aware types with appropriate special members and documented invariants.
11. Explain container invalidation and its effect on pointers, references and iterators.
12. Apply and verify exception-safe resource management.

| Programme outcome (`COURSE.md`) | Learning outcomes |
| --- | --- |
| PO1: Linux software in modern C++ | 1–12 |
| PO3: Memory, concurrency and resource lifecycles (memory and lifecycles only) | 1–12 |
| PO7: Test, harden, measure and document | 4, 11, 12 |

This mapping adds no assessment requirements.

## 3. Prerequisites

Learners complete the Foundation Pathway and M01, and can:

- Write, build and run small C++23 programs and resolve ordinary build errors.
- Use functions, reference parameters and introductory classes.
- Use basic pointer and reference syntax, `nullptr` and `const`.
- Use `std::string`, `std::vector`, range-based `for` and basic iterators.
- Recognise `std::unique_ptr`, `std::shared_ptr` and their `make_` functions.
- Perform basic Git operations.

### Optional Refresher

About 2 hours, taken from the P01–P03 reading budgets: container operations, pointer and reference syntax, and the purpose of smart pointers. It is not assessed.

## 4. Scope

**Included:** the topics in Section 5.

**Excluded:** sanitizer investigation workflows (M03), virtual memory (M06), concurrency and shared-state synchronisation (M07), advanced templates, custom allocators, placement construction, lock-free reclamation, memory profiling and kernel development.

### Verification Tools

Use AddressSanitizer (with leak detection) and UndefinedBehaviorSanitizer as pass/fail checks:

```bash
-g -fsanitize=address,undefined -fno-sanitize-recover=all
```

A clean run covers only the paths executed. Learners are not required to execute undefined behaviour to demonstrate a defect.

### Workload

The 75 hours cover all learner effort, including reading, practical work, evidence and the D06 report. Practical allocations include each activity. Estimates are provisional until piloted.

## 5. Technical Content

### 5.1 Storage Duration and Object Lifetime

- Automatic, static, thread and dynamic storage duration.
- Initialization, destruction and their order.
- Scope and lifetime.
- An object's lifetime can differ from that of its storage.

A minimal `thread_local` example is sufficient; concurrency belongs to M07.

### 5.2 Values, Pointers and References

- Initialization, binding, null and `const` qualification.
- Borrowing and non-owning access; pointers and references do not imply ownership.
- Dangling risks from returned references and views, temporaries and lambda reference captures.

Demonstrate violations by inspection, compiler diagnostics or safe experiments.

### 5.3 Ownership and Borrowing

Ownership is responsibility for a resource's lifetime. Cover exclusive and shared ownership, borrowing, transfer and interface contracts. Learners identify who owns each resource, who borrows it and what prevents access after destruction.

### 5.4 RAII and Resource Management

- Constructors, destructors and deterministic release.
- Standard-library resource types and the Rule of Zero.
- Destructors must not let exceptions escape.

Manual management is shown only to explain what RAII solves.

### 5.5 Copy and Move Semantics

- Copy and move constructors and assignment operators, including self-assignment.
- Lvalues, rvalues and ownership transfer.
- Rules of Zero, Three and Five.
- `std::move` is a cast; it does not itself move anything.
- Moved-from standard-library objects are generally valid but unspecified. User-defined types preserve their documented invariants.
- Mark move operations `noexcept` when they cannot throw. During reallocation, `std::vector` may copy instead if moving can throw.

### 5.6 Smart Pointers

- `std::unique_ptr` is the default; use `std::make_unique`.
- `std::shared_ptr` keeps an object alive while owners remain.
- `std::weak_ptr` observes without extending lifetime and can break cycles. It provides no notification.
- `weak_ptr::lock()` returns a `shared_ptr`, empty if the object has gone.
- With `std::make_shared`, a remaining `weak_ptr` can keep the storage allocated after the object is destroyed.

Shared ownership requires an ownership graph and a reason why exclusive ownership is insufficient.

#### 5.6.1 Shared-Ownership Scenario

A single-threaded document application has an `EditorView`, a `SpellChecker` and a `DocumentMonitor`. The editor and spell checker both need the `Document`. Neither they nor any enclosing owner is guaranteed to outlive the other user, so each holds a strong reference. The monitor only checks whether the document still exists.

```text
EditorView ─────── shared_ptr ──┐
SpellChecker ───── shared_ptr ──┼──> Document
DocumentMonitor ── weak_ptr ────┘
```
