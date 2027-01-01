# M02: Memory and Ownership in C++

| Field | Value |
| --- | --- |
| Status | Proposed |
| Stage | 1: Meet the Machine |
| Duration | 5 weeks (pending pilot) |
| Workload | 75 hours, 15 per week (estimate) |
| Platform | Linux x86-64 |
| Language | C++23 |
| Toolchain | Clang (primary), GCC (compatibility), CMake, Ninja |
| Prerequisites | Foundation Pathway and M01 |
| Last reviewed | 1 January 2027 |

## 1. Purpose

Develop the ability to reason about object lifetime, resource ownership and memory safety, and to design predictable resource lifecycles with RAII and the standard library.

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
| PO3: Memory and resource lifecycles (concurrency comes later) | 1–12 |
| PO7: Test, harden, measure and document | 4, 11, 12 |

## 3. Prerequisites

Learners can:

- Write, build and run C++23 programs and resolve basic diagnostics.
- Use functions, reference parameters and introductory classes.
- Use basic pointer and reference syntax, `nullptr` and `const`.
- Use `std::string`, `std::vector`, range-based `for` and basic iterators.
- Recognise `std::unique_ptr`, `std::shared_ptr` and their `make_` functions.
- Perform basic Git operations.

An optional refresher of about 2 hours, within the practical budgets, covers containers, pointer and reference syntax and smart-pointer recognition. It is not assessed.

## 4. Scope

**Included:** the topics in Section 5.

**Excluded:** sanitizer investigation workflows (M03), virtual memory (M06), concurrency (M07), manual memory management as a technique, custom allocators, placement construction, advanced templates, profiling and kernel development.

## 5. Technical Content

### 5.1 Lifetime and Storage

- Automatic, static, thread and dynamic storage duration.
- Construction and destruction order.
- Storage existing does not mean an object is alive.

A minimal `thread_local` example needs no synchronisation.

### 5.2 Values, Pointers and References

Nullability, binding, `const`, parameters and return types. Access is not ownership. Cover dangling returns, temporaries and lambda reference captures.

### 5.3 Ownership and Borrowing

Identify who owns, who borrows and what keeps borrowed objects alive. Exclusive ownership is the default.

### 5.4 RAII and Special Members

Deterministic release, stack unwinding and the Rules of Zero, Three and Five. Destructors must not let exceptions escape.

### 5.5 Copy and Move

- `std::move` is a cast; it moves nothing by itself.
- Moved-from standard-library objects are generally valid but unspecified.
- Cover self-assignment and documented invariants.
- Mark moves `noexcept` when they cannot throw. For copyable elements with throwing moves, `std::vector` copies during reallocation.

### 5.6 Smart Pointers

- `std::unique_ptr` transfers exclusive ownership.
- `std::shared_ptr` keeps an object alive while owners remain.
- `std::weak_ptr` observes without extending lifetime; `lock()` is empty after expiry. It provides no notification.
- With `std::make_shared`, weak references can keep storage allocated after destruction.

Shared-ownership scenario, single-threaded: neither the editor, the spell checker nor any enclosing owner is guaranteed to outlive the other user.

~~~text
EditorView ─────── shared_ptr ──┐
SpellChecker ───── shared_ptr ──┼──> Document
DocumentMonitor ── weak_ptr ────┘
~~~

### 5.7 Views and Invalidation

`std::span` and `std::string_view` borrow. `std::vector` reallocation invalidates all pointers, references and iterators to elements; without reallocation, insertion and erasure still invalidate from the modification point. `std::list` erasure invalidates only handles to erased elements.

### 5.8 Exception Safety

| Guarantee | Meaning |
| --- | --- |
| Basic | Invariants hold and nothing leaks; state may change |
| Strong | Failure leaves observable state unchanged |
| No-throw | No exception reaches the caller |

Cleanup alone does not prove the strong guarantee.

## 6. Practical Work

All practicals are mandatory. Hours include reading, evidence and writing.

Build with `-Wall -Wextra -Wpedantic -g -fsanitize=address,undefined -fno-sanitize-recover=all`. Sanitizers are pass/fail checks here. Never execute undefined behaviour to demonstrate a defect.

### P01: Lifetime (10 hours)

- [ ] All four storage durations are demonstrated with construction and destruction logs.
- [ ] A dangling risk is identified and corrected without invalid access.

### P02: Ownership Interfaces (12 hours)

- [ ] An ambiguous interface is refactored to show owners and borrowers.
- [ ] Value, pointer and reference choices are justified.
- [ ] `std::unique_ptr` transfer and destruction are demonstrated.

### P03: RAII and Exception Safety (18 hours)

Build an RAII type using the Rule of Zero, then run this example.

~~~cpp
#include <iostream>
#include <memory>
#include <stdexcept>
#include <vector>

struct AuditRecord {
    int timeout;
    explicit AuditRecord(int t) : timeout(t) { std::cout << "record created\n"; }
    ~AuditRecord() { std::cout << "record destroyed\n"; }
};

struct Settings {
    int timeout = 30;
    std::vector<std::unique_ptr<AuditRecord>> history;

    // Basic guarantee: state changes before the failure.
    void update_basic(int t) {
        if (t <= 0) throw std::invalid_argument("timeout");
        timeout = t;
        auto record = std::make_unique<AuditRecord>(t);
        throw std::runtime_error("injected");
    }

    // Strong guarantee: prepare, then commit.
    void update_strong(int t, bool fail) {
        if (t <= 0) throw std::invalid_argument("timeout");
        auto record = std::make_unique<AuditRecord>(t);
        if (fail) throw std::runtime_error("injected");
        history.push_back(std::move(record));
        timeout = t;
    }
};

int main() {
    Settings a;
    try { a.update_basic(60); }
    catch (const std::exception& e) { std::cout << e.what() << '\n'; }
    std::cout << a.timeout << ' ' << a.history.size() << '\n';  // 60 0

    Settings b;
    try { b.update_strong(60, true); }
    catch (const std::exception& e) { std::cout << e.what() << '\n'; }
    std::cout << b.timeout << ' ' << b.history.size() << '\n';  // 30 0
}
~~~

The invariant is a positive timeout and valid records, not one record per timeout value.

- [ ] Release is shown on normal and exceptional exits.
- [ ] Both guarantees and the commit order are explained.

### P04: Copy and Move (18 hours)

Write a type that owns a handle from a small supplied or mock API, with a live-handle count. Implement all five special members.

~~~cpp
#include <iostream>
#include <vector>

struct Widget {
    int id;
    explicit Widget(int i) : id(i) { std::cout << "construct " << id << '\n'; }
    Widget(const Widget& o) : id(o.id) { std::cout << "copy " << id << '\n'; }
    Widget(Widget&& o) noexcept(false) : id(o.id) { std::cout << "move " << id << '\n'; }
};

int main() {
    std::vector<Widget> v;
    v.reserve(2);
    v.emplace_back(1);
    v.emplace_back(2);
    std::cout << "capacity " << v.capacity() << '\n';
    v.emplace_back(3);
    std::cout << "capacity " << v.capacity() << '\n';
}
~~~

Predict the output, run it, change `noexcept(false)` to `noexcept`, and repeat.

- [ ] Copy, move and self-assignment tests pass, and the handle count returns to zero.
- [ ] Moved-from state and invariants are documented.
- [ ] Predictions and both logs are explained. Capacity values are reported as observations.

### P05: Sharing, Views and Invalidation (17 hours)

Implement the §5.6 scenario, two Parent/Child executables (strong cycle and weak parent), `std::span` and `std::string_view` uses, and `vector` and `list` invalidation experiments.

Run the strong-cycle executable with `ASAN_OPTIONS=detect_leaks=0` to observe missing destructor calls, then once with leak detection to record the report.

- [ ] Strong counts at each lifecycle step match the ownership graph.
- [ ] `lock()` succeeds before expiry and is empty afterwards.
- [ ] The cycle's destructors do not run; the weak version's do.
- [ ] Vector reallocation is shown by capacity change, without using old handles.
- [ ] Surviving `list` handles remain usable.

## 7. Deliverables

Every log includes build command, run command and output.

| ID | Deliverable | Acceptance criteria |
| --- | --- | --- |
| D01 | Lifetime evidence (P01) | P01 criteria met |
| D02 | Ownership design (P02) | Code, diagram and rationale agree |
| D03 | RAII and exception evidence (P03) | P03 criteria met |
| D04 | Copy and move evidence (P04) | P04 criteria met |
| D05 | Sharing and invalidation evidence (P05) | P05 criteria met |
| D06 | Engineering report, 1,500–2,500 words | Meets the requirements below |

### D06 Requirements

Cover ownership decisions, lifetime risks, move semantics, `noexcept` and reallocation, exception safety and invalidation. Cite this evidence, and separate observations from language guarantees.

| ID | Evidence |
| --- | --- |
| E1 | Storage-duration log |
| E2 | Lifetime-risk analysis |
| E3 | RAII release log |
| E4 | Basic and strong guarantee logs |
| E5 | Copy and move source and log |
| E6 | Reallocation prediction, source and logs |
| E7 | Strong and weak cycle logs |
| E8 | Expired `weak_ptr` log |
| E9 | Ownership diagrams |
| E10 | `vector` invalidation source and log |
| E11 | `list` erasure source and log |

### Outcome Traceability

| Learning outcomes | Practical | Deliverable |
| --- | --- | --- |
| 1–2 | P01 | D01 |
| 3, 5, 7 | P02 | D02 |
| 4 | P01, P05 | D01, D05 |
| 6, 12 | P03 | D03 |
| 9–10 | P04 | D04 |
| 8, 11 | P05 | D05 |

## 8. Exit Criteria

- [ ] D01–D06 are accepted.
- [ ] A fresh clone builds and passes the documented checks with Clang and GCC.
- [ ] The learner can explain and modify the work independently.
- [ ] No failed or skipped check is recorded as passed.

## 9. Pilot Validation

Aim for at least five learners. Record hours per practical, prerequisite gaps, example failures, unclear criteria and assessment disagreements.

Revise if the median total falls outside 60–90 hours, a core concept needs undocumented support, or an outcome cannot be assessed. A passed pilot does not approve the module; Programme approval is separate.
