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
- Range-based `for` over containers, and basic iterator use: `begin()`, `end()`, dereference, increment.

**Smart pointers (awareness only)**

- Awareness that `std::unique_ptr` and `std::shared_ptr` exist in `<memory>` and are intended to represent ownership.
- No prior experience of designing ownership models is required.

M02 assumes that learners can write, compile and execute small C++ programs without requiring instruction on the initial toolchain setup.

**Not assumed — taught within M02**

- Ownership and borrowing as design concepts (Section 5.3).
- RAII, Rule of Zero, Rule of Three, Rule of Five (Sections 5.4, 5.5).
- Move semantics and value categories (Section 5.5).
- `std::weak_ptr`, `std::span`, `std::string_view` (Sections 5.6, 5.7).
- Container invalidation rules (Section 5.7).
- Exception-safety guarantees (Section 5.8).
- Sanitizers and systematic debugging workflows (M03).

### M02 Toolkit (orientation only)

M02 assumes container fluency, syntax-level familiarity with pointers and references, and awareness of smart pointers. The toolkit is a short orientation for learners who need to refresh these, or who meet the prerequisites nominally but not comfortably. It is **not** a substitute for instruction and it does not duplicate Section 5.

**Contents**

1. **Container refresh.** `std::vector` and `std::string` operations used in M02: construction, `size()` and `capacity()`, iteration. Does not cover invalidation rules — these are taught in Section 5.7.
2. **Pointer and reference syntax refresh.** Declaring, address-of, dereference, binding, `const`-qualification. Does not cover lifetime or ownership — these are taught in Sections 5.2 and 5.3.
3. **Smart-pointer orienting introduction.** What `std::unique_ptr` and `std::shared_ptr` are for, that they live in `<memory>`, and that `std::make_unique` and `std::make_shared` exist. Does not cover ownership design, cycles or `std::weak_ptr` — these are taught in Section 5.6.

**Not in the toolkit** (taught elsewhere in M02 or in later modules): move semantics and value categories (5.5); exception safety (5.8); container invalidation (5.7); `std::span` and `std::string_view` (5.7); sanitizers (M03); toolchain and build pipeline (M01).

**Size and budgeting.** Approximately 2 hours, drawn from the reading allocations of P01–P03. The toolkit does not increase the 75-hour module total.

**Assessment.** The toolkit is orientation material and is not separately assessed. Competence is assessed through the practicals and D01–D06.

**Safeguard.** A learner who has completed the prerequisites should not need the toolkit. Its purpose is to close the gap between *has seen* and *is fluent* without turning M02 into a foundation module.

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

### Workload interpretation

The module's 75-hour workload estimate represents **total learner effort** across the five-week, 15-hours-per-week schedule. It is not practical-only effort, and no additional hours are budgeted for instruction, reading, assessment, revision or D06 report preparation.

The hour allocations in Section 6 are the **budget for each practical**. Each allocation includes, for that practical:

- reading and study of the relevant technical content;
- implementation of the practical tasks;
- verification and production of the required evidence;
- the written explanations and notes that contribute to D01–D05;
- the portion of D06 report preparation that draws on that practical.

D06 is an integrating deliverable and does not have a separate hour allocation. Its preparation is distributed across the practicals that produce the evidence it references. Each practical produces its evidence and supporting notes; the final integration of those notes into the technical report is budgeted within P05 and the earlier practicals' writing allocations.

If instruction is delivered outside M02 (for example in the Foundation Pathway or M01), the 75 hours are self-study and practical effort. If instruction is delivered within M02, it is embedded in the practical work and counted within the practical budgets.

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

The practical hours are the time budget for each practical and together account for the module's total learner effort. No additional hours are budgeted for instruction, reading, assessment or D06. See Section 4, Workload interpretation.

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
- **P04-T8:** Demonstrate the effect of a `noexcept` move constructor on standard-container reallocation (see below).
- Apply the Rule of Zero where possible.
- Identify when the Rule of Three or Rule of Five is relevant.
- Document the valid state of moved-from user-defined objects.

#### P04-T8: `noexcept` Move Constructor and Container Growth

**Objective:** Understand how the exception specification of a move constructor affects move-versus-copy selection during standard-container reallocation, and connect that to the strong exception-safety guarantee.

**Scope note.** This exercise concerns the **move constructor**, not the move-assignment operator. Vector reallocation constructs new elements in new storage and destroys old ones; the operation the container chooses between is therefore copy-construction versus move-construction. The relationship is a preference, not an unconditional requirement. A standard-library implementation can prefer copying existing elements when the move constructor may throw **and the element type is copy-insertable**. If the type is not copy-insertable and its move constructor may throw, the strong guarantee may not be available at all — the implementation proceeds with the move path and the guarantee is weaker. Learners must not conclude that `noexcept` is universally required for every move operation.

Tasks:

1. **Define a value type without `noexcept`.** Implement copy and move constructors with observable logging; omit `noexcept` from the move constructor.

   ```cpp
   struct Widget {
       int id;
       Widget(int i) : id(i) {}
       Widget(const Widget&  o) : id(o.id) { std::cout << "copy\n"; }
       Widget(Widget&& o)       : id(o.id) { std::cout << "move\n"; }  // not noexcept
   };
   ```

2. **Force reallocation.** Insert enough `Widget` elements into a `std::vector` to trigger at least one reallocation. Record:
   - the capacity growth observed by the learner's implementation,
   - operation counts for **construction of the newly inserted element** (which is separate from the reallocation work),
   - operation counts for **re-construction of the existing elements** during reallocation.

   Distinguishing the two is essential — the inserted element is not part of the reallocation path, and conflating them produces misleading counts.

3. **Add `noexcept`.** Change the move constructor to `Widget(Widget&&) noexcept`. Re-run and record the change in the reallocation operation counts.

4. **Explain the mechanism.** In the written analysis:
   - Explain why a standard-library implementation can prefer copying existing elements during vector reallocation when the move constructor may throw and copying is available.
   - Explain how a `noexcept` move constructor permits the implementation to use the move path while preserving the strong exception-safety guarantee.
   - Note the qualification: if the type is not copy-insertable and the move constructor may throw, the strong guarantee may not be available. `noexcept` is not unconditionally required for every move operation.

5. **Record observed, not prescribed, values.** Capacity-growth patterns and operation counts depend on the standard-library implementation and must be recorded as observed results. Learners must not present a specific capacity sequence or count as universal.

Evidence (augments D04):

- Source files for both variants (without and with `noexcept`).
- Execution logs showing capacity growth observed for the implementation used, reallocation-path operation counts before and after `noexcept`, and construction of the newly inserted element reported separately.
- Written explanation linking `noexcept` on the move constructor to the strong exception-safety guarantee and the container's reallocation strategy.
- A one-line prediction test: *"Given `Widget`, will `std::vector` use the move-construction or copy-construction path for existing elements during reallocation?"* — the learner's answer must match the observed log.

Constraints: No new deliverable; evidence augments D04. Fits within P04's 18-hour budget. Deterministic, defined behaviour — no sanitizers or UB demonstrations.

Exit-criterion alignment: Supports the LO10 criterion: *"Declare and justify a `noexcept` move constructor, and demonstrate how its exception specification affects move-versus-copy selection during standard-container reallocation."*

Evidence for D04 (overall):

- Source files.
- Copy and move operation output.
- Explanation of the relevant special member functions.
- Documentation of object invariants before and after move operations.
- P04-T8 evidence as listed above.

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
- **P05-T6:** Demonstrate ownership cycles and cycle breaking with `std::weak_ptr` (see below).
- Use `std::span` or `std::string_view` for non-owning access.
- Demonstrate controlled `std::vector` reallocation and explain invalidation.
- Include a controlled failure that demonstrates the strong exception-safety guarantee by verifying that the relevant observable state remains unchanged.

#### P05-T6: Ownership Cycles and Cycle Breaking

**Objective:** Construct a `std::shared_ptr` ownership cycle, demonstrate the leak it causes, and break the cycle using `std::weak_ptr` — producing reproducible destructor and `lock()` evidence for both states.

Tasks:

**T6.1 — Cyclic experiment (separate executable)**

Define `Parent` and `Child`, each holding a `std::shared_ptr` to the other, with destructors emitting identifiable output:

```cpp
struct Child;

struct Parent {
    std::shared_ptr<Child> child;
    ~Parent() { std::cout << "Parent destroyed\n"; }
};

struct Child {
    std::shared_ptr<Parent> parent;   // Cycle
    ~Child() { std::cout << "Child destroyed\n"; }
};

int main() {
    {
        auto parent = std::make_shared<Parent>();
        auto child  = std::make_shared<Child>();
        parent->child = child;
        child->parent = parent;
    }
    // Neither "Parent destroyed" nor "Child destroyed" is printed.
}
```

Record that **neither destructor runs** and explain why reference counts never reach zero.

**T6.2 — Broken-cycle experiment (separate executable)**

Change exactly one ownership edge — `Child::parent` — to `std::weak_ptr<Parent>`. Retain an **external weak observer** outside the ownership scope so `lock()` can be tested after lifetime end. Report the result explicitly in the log (do not rely on `assert()`, which is disabled when `NDEBUG` is defined):

```cpp
struct Child {
    std::weak_ptr<Parent> parent;     // Cycle broken
    ~Child() { std::cout << "Child destroyed\n"; }
};

int main() {
    std::weak_ptr<Parent> observer;   // Retained outside the scope

    {
        auto parent = std::make_shared<Parent>();
        auto child  = std::make_shared<Child>();
        parent->child = child;
        child->parent = parent;
        observer = parent;
    }

    // "Parent destroyed" and "Child destroyed" are printed.

    const auto locked = observer.lock();
    if (locked) {
        std::cout << "Observer still owns a live object\n";
    } else {
        std::cout << "Observer expired\n";
    }
}
```

Record that **both destructors run** and that the log prints `Observer expired`.

**T6.3 — Ownership graphs**

Produce graphs for both experiments, showing strong-reference edges and the `weak_ptr` observation edge. Label reference counts at scope exit.

Evidence (augments D05):

- Source files for both experiments as **separate executables**.
- Execution logs: cyclic (neither destructor runs); broken (both destructors run; `Observer expired` printed after scope exit).
- Ownership graphs (cyclic and broken).
- Short written analysis: which edge forms the cycle, why the leak occurs, why `weak_ptr` is the minimal fix, and why the external weak observer is required to observe `lock()` behaviour after destruction.

Constraints: Independent executables required. No raw pointers, manual `reset()` calls, or `clear()`-before-scope-exit tricks. Must fit within P05's 17-hour budget.

Exit-criterion alignment: Operationalises the LO8 criterion ("Use `std::weak_ptr` to avoid ownership cycles…") with observable, reproducible evidence.

Evidence for D05 (overall):

- Complete source code.
- Ownership graph.
- Explanation of exclusive and shared ownership decisions.
- Evidence that both independently managed components can access the shared resource while it remains alive.
- Evidence of `weak_ptr::lock()` behaviour before and after resource destruction.
- **P05-T6 evidence** as listed above.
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
| D04 | Copy and Move Exercises | Examples demonstrating copy operations, move operations, special member functions and `noexcept` move-constructor effects on reallocation. |
| D05 | Resource Catalogue | A small project demonstrating ownership, smart pointers, ownership-cycle handling, non-owning views and container invalidation. |
| D06 | Technical Report | An evidence-backed technical report explaining ownership decisions, lifetime risks, move semantics, exception safety and verification evidence. See D06 Acceptance Requirements. |

All deliverables must:

- Compile using the prescribed C++23 toolchain.
- Include the source code required to reproduce the exercises.
- Include clear build and execution instructions.
- Avoid undefined behaviour in executable demonstrations.
- Explain relevant ownership and lifetime assumptions.
- Use standard-library facilities where appropriate.

D06 does not have a separate hour allocation. Its preparation is distributed across the practicals that produce the evidence it references, and its final integration is budgeted within P05 and the earlier practicals' writing allocations.

### 7.1 LO1–LO12 Traceability Table

Status vocabulary: **`Covered`** — exit criterion exists and matches LO; **`Covered–extend`** — exit criterion exists and is strengthened by added evidence; **`Gap`** — exit criterion must be added.

| LO | Learning outcome (abbrev.) | Practical(s) | Deliverable(s) | Exit criterion (§8, final text) | Status |
| --- | --- | --- | --- | --- | --- |
| LO1 | Storage duration, lifetime, init/destruction | P01 | D01 | Explain storage duration and object lifetime; trace object construction and destruction. | Covered |
| LO2 | Automatic, static, thread, dynamic storage duration | P01 | D01 | Explain storage duration and object lifetime, **distinguishing automatic, static, thread and dynamic storage duration**. | Covered |
| LO3 | Value, pointer, reference semantics | P02 | D02 | **Distinguish value, pointer and reference semantics in parameter passing, return values and interface design, and predict the effect of each on object lifetime and mutability.** | Covered *(criterion added)* |
| LO4 | Dangling pointers/references, use-after-lifetime, invalidated views | P01, P02, P05 | D01, D02, D05 | Identify invalid lifetime relationships without executing undefined behaviour. | Covered |
| LO5 | Interfaces communicating ownership and borrowing | P02, P05 | D02, D05 | Distinguish owning and non-owning interfaces; design interfaces that make ownership expectations clear. | Covered |
| LO6 | RAII and Rule of Zero | P03 | D03 | Apply RAII to manage resources; prefer the Rule of Zero. | Covered |
| LO7 | `std::unique_ptr` exclusive ownership | P03, P05 | D03, D05 | Use `std::unique_ptr` for exclusive ownership. | Covered |
| LO8 | `std::shared_ptr` / `std::weak_ptr` | P05 | D05 | Justify shared ownership when it is genuinely required; use `std::weak_ptr` to avoid ownership cycles or observe an object without extending its lifetime. | Covered–extend |
| LO9 | Copy/move ops, value categories, ownership transfer | P04 | D04 | Explain copy and move operations; use `std::move` correctly; **correctly predict whether a `std::move` expression results in a move or a copy for a given type, and explain why.** | Covered *(criterion added)* |
| LO10 | Move-aware types, special member functions, invariants | P04 | D04 | Implement appropriate special member functions; preserve documented object invariants after move operations; **declare and justify a `noexcept` move constructor, and demonstrate how its exception specification affects move-versus-copy selection during standard-container reallocation.** | Covered–extend |
| LO11 | Container invalidation rules | P05 | D05 | Present (Non-Owning Views / Container Invalidation). | Covered–extend |
| LO12 | Exception-safe resource management | P03, P05 | D03, D05 | Present (basic/strong/no-throw; cleanup vs observable state). | Covered–extend |

**Coverage summary**

| Status | Count | LOs |
| --- | ---: | --- |
| Covered | 7 | 1, 2, 3, 4, 5, 6, 7 |
| Covered–extend | 5 | 8, 9, 10, 11, 12 |
| **Total** | **12** | |

### 7.2 D06 Technical Report — Acceptance Requirements

#### Purpose

The report is the integrating deliverable for M02. It requires the learner to explain and defend the ownership and lifetime decisions made across P01–P05, and to present reproducible evidence for the claims made about resource lifetimes, exception safety and container behaviour. It is assessed on **explanation and evidence**, not on prose style.

#### Length

- **Target:** 1,500–2,500 words, excluding code listings, logs and diagrams.
- Submissions outside 1,500–2,500 words are acceptable if they cover all required sections and evidence items; the range is guidance for scope, not a hard penalty boundary.
- The report must be readable in a single sitting; padding, restated definitions and code dumps do not count toward the target.

#### Required sections

The report must contain the following sections, in any order, each clearly headed:

1. **Ownership decisions.** For each non-trivial ownership relationship in D03 and D05, identify the owner, the borrower(s), and why that model was chosen. Where `std::shared_ptr` is used, include the ownership graph and the justification that exclusive ownership was insufficient.

2. **Lifetime risks identified.** For each lifetime defect inspected (from D01, D02, D05), name the defect class (dangling pointer, dangling reference, use-after-lifetime, invalidated view), the code location, how it was detected (compiler diagnostic, code inspection, static analysis), and why it is a defect. Learners must not have executed the defect.

3. **Move-semantics decisions.** Explain for D04 and D05 the choice of Rule of Zero, Three or Five for each non-trivial type; the state of moved-from objects; and how `std::move` behaviour was predicted and verified.

4. **`noexcept` and container reallocation.** Summarise the P04-T8 finding: the observed reallocation behaviour, the move-constructor exception specification, and the connection to the strong exception-safety guarantee. State the qualification about non-copy-insertable types.

5. **Exception-safety evidence.** For each claimed guarantee (basic, strong, no-throw), state what was claimed, what was verified, and the observable evidence. Distinguish **resource cleanup** from **preservation of observable state**; do not claim the strong guarantee on the basis of cleanup alone.

6. **Container invalidation evidence.** For the D05 vector experiment, state the operation performed, the container's pre-condition (size equals capacity at the moment before reallocation), the observed effect on pointers/references/iterators, and — from the contrast exercise — at least one container operation that does **not** invalidate every reference.

#### Minimum evidence checklist

The report must reference, and the D01–D05 submission must include, at least the following observable evidence:

| # | Evidence | Source | Reproducible? |
| --- | --- | --- | --- |
| E1 | Construction/destruction order log for storage-duration examples | P01 | Yes — single executable, printed order |
| E2 | Dangling-reference defect identified without execution | P02 | Yes — code excerpt plus diagnostic or inspection note |
| E3 | Resource-lifecycle log showing deterministic release on scope exit | P03 | Yes — destructor output |
| E4 | Basic-guarantee evidence: object invariants preserved and no leak after a controlled failure | P03 | Yes — before/after invariant output |
| E5 | Copy/move operation logs and moved-from state documentation | P04 | Yes — operation output plus asserted invariants |
| E6 | `noexcept` reallocation log (existing-element path, before and after `noexcept`, with capacity growth recorded as observed) | P04-T8 | Yes — two executables or one with a compile-time toggle, output shown |
| E7 | Ownership-cycle destructor log (cyclic: no destruction; broken: both destructors run) | P05-T6 | Yes — two separate executables |
| E8 | `weak_ptr::lock()` result after destruction ("Observer expired") | P05-T6 | Yes — printed to log |
| E9 | Ownership graph(s), including the cycle and the broken-cycle observer edge | P05 / P05-T6 | Yes — diagram in report or separate file |
| E10 | Vector-reallocation invalidation evidence (see below) | P05 | Yes — capacity and address output, no dereference of invalidated handles |
| E11 | Non-invalidating container contrast (pending M1 contrast exercise insertion) | P05 or P02 | Yes — operation log plus explanation |

**E10 — Vector-reallocation invalidation evidence (final):**

- Record the vector's size and capacity before the operation.
- Ensure `size() == capacity()` before inserting the element that triggers reallocation.
- Record the address of an existing element before reallocation, **without retaining or subsequently evaluating its invalidated pointer or reference**.
- Trigger reallocation and record the new capacity and the address of the corresponding element in the new storage.
- Explain which pointers, references and iterators were invalidated according to the container's specification.
- **Never dereference, compare or otherwise use invalidated handles.**

**E11 note:** The non-invalidating contrast exercise that E11 requires is scheduled for a pending revision of P05/P02 (M1). Until that task is inserted, learners should complete the contrast as part of their D05 evidence and reference it from the report.

Every claim in the report must reference at least one of E1–E11 by identifier or by an unambiguous pointer to the source, log or diagram.

#### Acceptance conditions

The report is accepted when **all** of the following are true:

1. All six required sections are present and non-empty.
2. Every claim of a lifetime defect, ownership decision or exception-safety guarantee is supported by at least one of E1–E11.
3. Resource cleanup and preservation of observable state are distinguished wherever the strong or basic guarantee is claimed.
4. The `noexcept` discussion identifies the move **constructor** (not move-assignment) as the relevant operation for reallocation, and states the qualification about non-copy-insertable types.
5. Observed capacity-growth values and operation counts are presented as observed, not as universal values.
6. The report contains no claim supported only by "it works" or by an assertion that could be disabled under `NDEBUG`.
7. The report does not present an executed undefined-behaviour demonstration as evidence; lifetime defects are identified by inspection, diagnostics or safe experiment only.
8. The report must distinguish observed experimental results from guarantees provided by the C++ standard. Implementation-dependent capacity growth and operation counts must not be presented as portable guarantees.

#### Rejection conditions (common failure modes)

A report is returned for revision if any of the following apply:

- Strong exception-safety guarantee claimed on the basis of resource cleanup alone.
- `noexcept` presented as unconditionally required for every move operation.
- Ownership cycles described only conceptually, without the destructor-log evidence from E7.
- `weak_ptr::lock()` result inferred from `assert()` rather than reported in output.
- Container invalidation claimed as "all modifications invalidate everything," with no contrast operation.
- Move-assignment and move-constructor conflated in the reallocation discussion.

#### Relationship to other deliverables

D06 is the integrating deliverable; it references evidence produced in D01–D05 rather than duplicating it. Source code and logs are part of D01–D05 submissions, not D06 itself. D06 contains the explanation, the ownership graphs, the evidence index, and any short code excerpts required to make a point.

## 8. Exit Criteria

M02 is complete when the learner can demonstrate the following competencies.

### Object Lifetime

- Explain storage duration and object lifetime, distinguishing automatic, static, thread and dynamic storage duration.
- Trace object construction and destruction.
- Identify invalid lifetime relationships without executing undefined behaviour.

### Values, Pointers and References

- Distinguish value, pointer and reference semantics in parameter passing, return values and interface design, and predict the effect of each on object lifetime and mutability.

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
- Correctly predict whether a `std::move` expression results in a move or a copy for a given type, and explain why.
- Implement appropriate special member functions.
- Preserve documented object invariants after move operations.
- Declare and justify a `noexcept` move constructor, and demonstrate how its exception specification affects move-versus-copy selection during standard-container reallocation.

### Non-Owning Views

- Use `std::span` and `std::string_view` appropriately.
- Explain their lifetime requirements.
- Explain container invalidation rules and their effect on pointers, references and iterators.

### Exception Safety

- Distinguish basic, strong and no-throw exception-safety guarantees.
- Apply exception-safe resource management.
- Verify that object invariants and resource ownership are preserved when operations fail.
- Distinguish resource cleanup from preservation of observable state.

---

## Revision record

The following amendments were integrated into this revision against the previously proposed specification:

| Item | Section | Summary |
| --- | --- | --- |
| Header workload field | Header | Restated as total learner effort, with pointer to Workload interpretation. |
| §3 Prerequisites | §3 | Explicit container, pointer/reference and smart-pointer awareness competencies; "not assumed" list added. |
| M02 Toolkit | §3 | Orientation-only subsection for container, pointer/reference and smart-pointer refresh; ~2 h, drawn from P01–P03 reading allocations. |
| Workload interpretation | §4 | Explicit statement that 75 h is total learner effort; practical budgets absorb reading, implementation, verification and D06 preparation. |
| P04-T8 | §6 | `noexcept` move-constructor exercise with reallocation evidence; distinguishes move-constructor from move-assignment, states copy-insertable qualification, records observed capacity growth. |
| P05-T6 | §6 | Ownership-cycle construction, leak demonstration and cycle breaking with `weak_ptr`; external observer retained; separate executables; `lock()` result reported in log. |
| D04, D05 descriptions | §7 | Updated to reflect P04-T8 and P05-T6 evidence. |
| §7.1 LO traceability table | §7.1 | LO1–LO12 mapped to practicals, deliverables and exit criteria; status vocabulary standardised. |
| §7.2 D06 acceptance requirements | §7.2 | Length, six required sections, E1–E11 evidence checklist (with revised E10), acceptance conditions (8), rejection conditions (7), relationship to D01–D05. |
| Exit criteria | §8 | LO2 amended; new Values, Pointers and References section (LO3); LO9 prediction criterion added; LO10 `noexcept` criterion added. |

Pending revisions (not in this version; scheduled):

- **M1** — Non-invalidating container contrast exercise (referenced by E11).
- **M2** — Worked shared-ownership scenario and graph.
- **M4** — Exception-safety negative example (cleanup without strong guarantee).
- **L2** — Canonical evidence vocabulary across P01–P05.
- **L3** — Pilot validation criteria.

Five practicals (P01–P05), the 75-hour total learner effort, deliverables D01–D06, and existing scope boundaries are preserved. The module remains **Proposed**; no change to `COURSE.md`, M01 or the progression rules is required.
