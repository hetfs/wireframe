
### 5.7 Non-Owning Views and Container Invalidation

Non-owning views provide access to existing objects or contiguous sequences without taking ownership of the underlying storage.

Learners study:

- `std::span<T>` as a non-owning view over a contiguous sequence.
- `std::string_view` as a non-owning view over character data.
- The relationship between a view and the lifetime of its underlying storage.
- Container operations that invalidate pointers, references and iterators.
- The distinction between an owning object and a non-owning view.
- The consequences of retaining a view after its underlying storage becomes invalid.

`std::span` and `std::string_view` do not extend the lifetime of the storage they reference. The caller must ensure that the underlying objects remain alive and accessible for the entire period in which the view is used.

Learners must not treat a view as an owner or assume that copying a view copies the underlying data.

#### 5.7.1 Container invalidation

Container operations can invalidate pointers, references and iterators into their elements.

Invalidation rules depend on the container and the operation. Learners must not assume that every mutation invalidates every existing handle.

The practical work uses `std::vector` to demonstrate reallocation.

When a vector reallocates, its existing elements are moved or copied into new storage. Pointers, references and iterators to the previous elements are invalidated.

Learners must understand the distinction between:

- An operation that changes the container without reallocating.
- An operation that causes reallocation.
- An operation that erases an element.
- An operation that invalidates only handles to particular elements.

The practical must establish a controlled reallocation by ensuring that the vector is full before an additional element is inserted.

Learners must record:

- The vector's size and capacity before insertion.
- The addresses of existing elements before insertion.
- The operation that causes reallocation.
- The vector's size and capacity after insertion.
- The observed addresses after insertion.
- Which previously obtained handles are invalidated.

The experiment must not dereference, compare or otherwise evaluate invalidated pointers, references or iterators. Learners must explain invalidation from the operation and the container's documented guarantees rather than attempting to demonstrate it through undefined behaviour.

#### 5.7.2 Non-invalidating contrast

Learners compare vector reallocation with erasure from `std::list`.

For `std::list`, erasing an element invalidates iterators and references to the erased element. Iterators and references to other elements remain valid.

The comparison must demonstrate that invalidation is container- and operation-specific.

Learners must explain:

- Why vector reallocation invalidates handles to its existing elements.
- Why erasing one list element does not invalidate handles to other elements.
- Why the erased element's handles must no longer be used.
- Why container choice and operation contracts matter when designing interfaces that retain non-owning handles.

No invalidated handle may be dereferenced or evaluated in either experiment.

### 5.8 Exception Safety

Exception safety describes the guarantees an operation provides when an exception occurs.

Learners study three guarantees.

| Guarantee | Required property |
| --- | --- |
| Basic guarantee | The operation leaves the program in a valid state, preserves the object's invariants and does not leak resources. Observable state may have changed. |
| Strong guarantee | The operation either succeeds completely or has no observable effect on the relevant state. |
| No-throw guarantee | The operation does not allow an exception to escape. |

The guarantees are not interchangeable.

Resource cleanup during stack unwinding does not, by itself, establish the strong exception guarantee. An operation can release every resource correctly while still leaving observable state partially changed.

Learners must identify:

- The state an operation modifies.
- The invariants that must remain true.
- The point at which an exception can occur.
- The resources that must be released.
- Whether observable state can change before failure.
- Which exception guarantee the operation actually provides.

The practical work uses controlled failure injection. Learners must not rely on undefined behaviour, uncontrolled allocation failure or environmental accidents to demonstrate exception-safety properties.

#### 5.8.1 Worked example: basic and strong guarantees

Consider a `Settings` object that stores a timeout and an audit history.

An operation changes the timeout and creates an audit record. A controlled failure is injected after the timeout has been changed but before the audit record is committed.

The original operation demonstrates the basic guarantee:

- The `Settings` object remains valid.
- Its timeout remains positive.
- Existing audit records remain valid.
- A temporary audit resource is released during exception unwinding.
- The timeout has changed even though the operation failed.

The relevant invariant is:

> The timeout is positive and every stored audit record contains a valid timeout.

It is not an invariant that every timeout value has a corresponding history record.

Under this invariant, the failed operation preserves object validity but changes observable state. It therefore demonstrates the basic guarantee, not the strong guarantee.

The original implementation must make the state-changing operation visible:

```cpp
timeout_ = new_timeout;
```

The learner must identify why changing `timeout_` before the controlled failure prevents the operation from providing the strong guarantee.

The temporary audit resource must be managed by `std::unique_ptr`. Its constructor and destructor must produce visible output so that cleanup during exception unwinding can be verified.

An illustrative audit record is:

```cpp
struct AuditRecord {
    explicit AuditRecord(int value) : timeout(value) {
        std::cout << "AuditRecord created: " << timeout << '\n';
    }

    ~AuditRecord() {
        std::cout << "AuditRecord destroyed: " << timeout << '\n';
    }

    int timeout;
};
```

The revised operation must provide the strong guarantee by preparing the required state before committing the timeout change.

The required ordering is:

1. Validate the requested timeout.
2. Construct the audit record under RAII.
3. Append the audit record to the history.
4. Update the timeout only after the append succeeds.

The validation helper may be implemented as:

```cpp
static int validate_timeout(int timeout) {
    if (timeout <= 0) {
        throw std::invalid_argument("Timeout must be positive");
    }

    return timeout;
}
```

The constructor can then validate its initial value:

```cpp
explicit Settings(int initial_timeout)
    : timeout_(validate_timeout(initial_timeout)) {}
```

The revised commit ordering relies on the following properties:

- Validation occurs before state is committed.
- The temporary audit record is managed by `std::unique_ptr`.
- Moving a `std::unique_ptr` into a vector is non-throwing.
- Appending a nothrow-movable `std::unique_ptr` to the history provides the strong guarantee for the vector operation.
- Assigning an `int` cannot throw.
- The timeout is updated only after the history append succeeds.

Learners must explain why this ordering preserves the relevant state if an earlier operation fails.

The experiment must record the original and revised behaviour, including resource creation and destruction, the injected exception, the timeout value and the history size.

The practical assessment requires learners to distinguish correct cleanup from preservation of observable state.

## 6. Practicals

M02 contains five practicals. Each practical produces a corresponding deliverable.

| Practical | Title | Hours | Deliverable |
| --- | --- | ---: | --- |
| P01 | Object Lifetime and Storage Duration | 10 | D01 |
| P02 | Pointers, References and Borrowing | 12 | D02 |
| P03 | RAII and Exclusive Ownership | 18 | D03 |
| P04 | Copy, Move and Special Member Functions | 18 | D04 |
| P05 | Shared Ownership, Views and Lifecycle Design | 17 | D05 |
| **Total** | | **75** | |

The allocations represent total learner effort for each practical. They include reading, implementation, compilation, execution, verification, evidence collection and written work.

D06 integrates evidence produced across P01–P05. It has no separate hour allocation.

### 6.1 P01: Object Lifetime and Storage Duration

<text></text>

**Allocation:** 10 hours

**Deliverable:** D01 — Object Lifetime Exercises

**Purpose**

Demonstrate an understanding of storage duration, object lifetime, initialization, construction and destruction.

**Required work**

Learners must:

1. Create examples demonstrating automatic and static storage duration.
2. Create a minimal `thread_local` example without requiring concurrent execution.
3. Demonstrate dynamic storage duration using an appropriate standard-library ownership facility.
4. Record construction and destruction order for objects with different lifetimes.
5. Explain the distinction between storage duration and object lifetime.
6. Identify dangling-pointer and dangling-reference risks through code inspection.
7. Explain why storage availability does not establish that an object is alive.
8. Demonstrate safe lifetime extension where applicable and distinguish it from cases where a temporary object's lifetime is not extended.

**Evidence**

- Source files for the lifetime and storage-duration examples.
- Execution logs showing construction and destruction order.
- Written analysis identifying the storage duration and object lifetime of each example.
- Written analysis explaining the lifetime risks in the supplied code.

**Safety requirement**

Learners must not deliberately access an object outside its lifetime. Invalid access must be explained through code inspection or safe diagnostics.

### 6.2 P02: Pointers, References and Borrowing

**Allocation:** 12 hours

**Deliverable:** D02 — Pointer and Borrowing Exercises

**Purpose**

Demonstrate the ability to distinguish values, pointers, references, ownership and borrowing.

**Required work**

Learners must:

1. Implement functions that accept values, pointers and references.
2. Demonstrate nullable pointer parameters and non-null reference parameters.
3. Compare pointer and reference return types.
4. Identify when a returned pointer or reference would outlive the object it refers to.
5. Analyse temporary-object lifetime and reference lifetime-extension rules.
6. Identify the risks of lambda reference captures whose referenced objects may not remain alive.
7. Design interfaces that communicate whether a function borrows an object or transfers ownership.
8. Explain why access through a pointer or reference does not imply ownership.

**Evidence**

- Source files demonstrating pointer, reference and value semantics.
- Execution logs for valid examples.
- Written analysis of ownership and borrowing contracts.
- Written analysis identifying dangling-access risks without executing invalid access.

### 6.3 P03: RAII and Exclusive Ownership

**Allocation:** 18 hours

**Deliverable:** D03 — RAII Resource Type

**Purpose**

Demonstrate deterministic resource management through RAII and exclusive ownership.

**Required work**

Learners must:

1. Implement a resource-owning type using RAII.
2. Demonstrate construction and destruction during normal scope exit.
3. Demonstrate cleanup during exception unwinding.
4. Apply the Rule of Zero where standard-library resource managers can provide the required behaviour.
5. Explain when the Rule of Three or Rule of Five becomes relevant.
6. Use `std::unique_ptr` to express exclusive ownership.
7. Demonstrate ownership transfer through move operations.
8. Explain why copying a `std::unique_ptr` is not permitted.
9. Analyse a controlled exception-safety failure using the `Settings` and `AuditRecord` scenario.

#### P03-M4: Basic and Strong Exception Guarantees

Learners must provide both the original and revised versions of the controlled-failure example.

**Original implementation**

The original implementation must:

- Change `timeout_` before the controlled failure.
- Create a temporary `AuditRecord` managed by `std::unique_ptr`.
- Inject a controlled exception after changing the timeout.
- Log `AuditRecord` construction and destruction.
- Preserve the `Settings` object's invariant.
- Leave the timeout changed after failure.
- Leave the history unchanged.

The execution log must demonstrate:

- The audit record was created.
- The controlled exception occurred.
- The audit record was destroyed during exception unwinding.
- The timeout remains `60`.
- The history size remains `0`.

Learners must explain why this implementation provides the basic guarantee rather than the strong guarantee.

They must identify the state-changing operation and explain why correct RAII cleanup does not restore the previous timeout.

**Revised implementation**

The revised implementation must:

- Validate the requested timeout before committing state.
- Construct the audit record under RAII.
- Append the audit record before updating the timeout.
- Update the timeout only after the append succeeds.
- Include a controlled failure test.
- Preserve the previous timeout and history when the operation fails.

The execution log must show that the timeout and history remain unchanged after the controlled failure. Resource destruction must remain visible.

Learners must explain why the revised ordering provides the strong guarantee for the operation's relevant state.

The invariant used in the analysis must be explicit:

> The timeout is positive and every stored audit record contains a valid timeout. The invariant does not require every timeout value to have a corresponding history record.

**Evidence**

- Source files for the RAII resource type.
- Source files for the original and revised exception-safety implementations.
- Execution logs showing normal destruction and exception unwinding.
- Execution logs showing the original and revised timeout and history states.
- Written analysis of the Rule of Zero and exclusive ownership decisions.
- Written analysis identifying the basic and strong guarantees and explaining the commit ordering.

### 6.4 P04: Copy, Move and Special Member Functions

**Allocation:** 18 hours

**Deliverable:** D04 — Copy and Move Exercises

**Purpose**

Demonstrate an understanding of copy and move operations, value categories and special member functions.

**Required work**

Learners must:

1. Implement an instrumented type with copy and move constructors.
2. Demonstrate copy construction and copy assignment.
3. Demonstrate move construction and move assignment.
4. Explain the role of lvalues, rvalues and value categories.
5. Explain why `std::move` does not itself move an object.
6. Record the state of a moved-from object without assuming that it is empty.
7. Explain the Rule of Zero, Rule of Three and Rule of Five.
8. Demonstrate how `std::vector` growth can invoke copy or move construction.
9. Compare vector reallocation behaviour when the move constructor is potentially throwing and when it is declared `noexcept`.

#### P04-T8: `noexcept` Move Constructor and Container Growth

This experiment focuses on the move constructor because vector reallocation constructs existing elements in new storage. It does not use move assignment as a substitute for observing reallocation.

Learners must:

1. Implement an instrumented `Widget` type with an identifier, copy constructor and move constructor.
2. Initially declare the move constructor as potentially throwing.
3. Fill a `std::vector<Widget>` to its current capacity.
4. Record the size and capacity.
5. Insert another element with `emplace_back(id)` to force reallocation.
6. Record the constructor calls and identifiers.
7. Repeat the experiment with the move constructor declared `noexcept`.
8. Compare the observed copy and move operations.
9. Explain why a standard-library implementation may prefer copying when a move can throw and the type is copy-insertable.
10. Explain how a non-throwing move constructor allows the implementation to move existing elements while preserving the strong exception guarantee.

The experiment must distinguish construction of the newly inserted element from reconstruction of existing elements during reallocation.

An illustrative instrumented type is:

```cpp
struct Widget {
    int id;

    explicit Widget(int value) : id(value) {
        std::cout << "construct: " << id << '\n';
    }

    Widget(const Widget& other) : id(other.id) {
        std::cout << "copy: " << id << '\n';
    }

    Widget(Widget&& other) noexcept(false) : id(other.id) {
        std::cout << "move: " << id << '\n';
    }
};
```

The second run changes the move constructor's exception specification to `noexcept` after confirming that the implementation cannot throw.

The execution logs must include:

- The identifiers of constructed elements.
- Construction of the newly inserted element.
- Copy and move calls for existing elements.
- The vector's observed capacity before and after insertion.
- The difference between the two exception specifications.

Learners must not assume a universal capacity-growth factor or a fixed constructor-call count.

When a type is copy-insertable and its move constructor may throw, an implementation can use copying to preserve the strong exception guarantee. If the type is not copy-insertable and its move constructor may throw, the strong guarantee may not be available for vector reallocation.

The analysis must distinguish standard-library guarantees from implementation-dependent observations.

**Evidence**

- Source files for the instrumented copy and move examples.
- Execution logs for copy and move operations.
- Execution logs for both P04-T8 configurations.
- Written analysis of value categories and `std::move`.
- Written analysis of moved-from states and special member functions.
- Written comparison of the two vector reallocation experiments.

### 6.5 P05: Shared Ownership, Views and Lifecycle Design

**Allocation:** 17 hours

**Deliverable:** D05 — Resource Catalogue

**Purpose**

Demonstrate the ability to design and explain ownership relationships involving exclusive ownership, shared ownership, weak observation and non-owning views.

**Required work**

Learners must:

1. Design a small resource catalogue with explicit ownership relationships.
2. Use `std::unique_ptr` where one component has exclusive ownership.
3. Justify any use of `std::shared_ptr` through an explicit ownership model.
4. Use `std::weak_ptr` for non-owning observation where shared ownership already exists.
5. Demonstrate the lifetime requirements of `std::span` and `std::string_view`.
6. Demonstrate a controlled `std::vector` reallocation and explain invalidation.
7. Compare vector reallocation with `std::list::erase`.
8. Demonstrate a strong ownership cycle and explain why the objects remain alive.
9. Break the cycle using `std::weak_ptr`.
10. Analyse the lifecycle of the shared Document Editor scenario.

#### P05-T5: Shared Ownership and Document Lifecycle

Implement four types:

- `Document`.
- `Editor`.
- `SpellChecker`.
- `DocumentObserver`.

The ownership model must be:

- `Editor` holds a `std::shared_ptr<Document>`.
- `SpellChecker` holds a `std::shared_ptr<Document>`.
- `DocumentObserver` holds a `std::weak_ptr<Document>`.

The lifecycle driver must:

1. Create the document through an external `std::shared_ptr<Document>`.
2. Create the editor and attach it to the document.
3. Create the spell checker and attach it to the document.
4. Create the weak observer.
5. Record the ownership count after each attachment.
6. Release the external `doc` strong reference.
7. Destroy the editor while the spell checker remains alive.
8. Verify that the document remains alive.
9. Destroy the spell checker.
10. Verify that the document is destroyed.
11. Use the observer to verify that the document has expired.

The expected ownership checkpoints are:

| Checkpoint | Expected strong-owner count |
| --- | ---: |
| Document created | 1 |
| Editor attached | 2 |
| SpellChecker attached | 3 |
| External `doc` reference released | 2 |
| Editor destroyed | 1 |
| SpellChecker destroyed | 0 |

The document destructor must run after the final strong owner is released.

The observer must report that the document has expired after destruction. A successful `lock()` before expiration must produce a temporary strong owner; a failed `lock()` after expiration must return an empty `std::shared_ptr`.

A public `document_use_count()` method may be used as a measurement aid for this practical. It is not a recommended production API and must not be used as a synchronization mechanism or business-logic decision.

The lifecycle driver must release the external strong reference before destroying the components. It must not use manual `reset()` or `clear()` operations to conceal an incorrect ownership model.

The written analysis must explain:

- Why Editor and SpellChecker are independent strong owners.
- Why destroying Editor does not destroy the document while SpellChecker remains alive.
- Why the document is destroyed after SpellChecker releases its ownership.
- Why DocumentObserver uses `std::weak_ptr`.
- Why a weak observer does not keep the document alive.

#### P05-T6: Ownership Cycles and Cycle Breaking

Create two separate executable experiments.

**Experiment A: Strong ownership cycle**

Implement a Parent–Child relationship in which both objects hold `std::shared_ptr` ownership of each other.

The experiment must:

- Construct both objects.
- Establish the strong ownership cycle.
- Log construction and destruction.
- Allow the external scope to end without manually clearing or resetting the cycle.
- Demonstrate that the destructors are not called because the strong ownership cycle remains.

**Experiment B: Weak ownership relationship**

Change the Child-to-Parent relationship to `std::weak_ptr`.

The experiment must:

- Construct both objects.
- Establish the weak relationship.
- Retain an external weak observer.
- Allow the external scope to end without manually clearing or resetting the relationship.
- Demonstrate that both destructors are called.
- Use `observer.lock()` to check the expired object.
- Print `Observer expired` when the lock returns an empty `std::shared_ptr`.

Learners must provide ownership graphs for both experiments and explain why the strong cycle prevents destruction while the weak relationship does not.

The two experiments must remain separate executables so that the cycle-breaking experiment does not conceal the behaviour of the original strong cycle.

#### P05-T7: Container Invalidation Contrast

Use `std::vector` and `std::list` to compare invalidation behaviour.

The vector experiment must:

- Fill the vector to capacity.
- Record the size, capacity and addresses of existing elements.
- Force reallocation with an additional insertion.
- Record the resulting size and capacity.
- Explain why previous pointers, references and iterators to vector elements are invalidated.

The list experiment must:

- Construct a list with multiple elements.
- Obtain iterators and references to separate elements.
- Erase one element.
- Explain why handles to the erased element are invalidated.
- Explain why handles to other elements remain valid.

The experiment must not dereference or evaluate an invalidated handle.

Learners must provide a written comparison explaining why invalidation rules are specific to the container and operation.

**Evidence**

- Source files for the resource catalogue.
- Source files for P05-T5, P05-T6 and P05-T7.
- Execution logs showing ownership checkpoints, destruction and observer expiration.
- Execution logs showing the vector reallocation experiment.
- Execution logs showing the list erasure experiment.
- Ownership diagrams for the Document Editor scenario and both ownership-cycle experiments.
- Written analysis justifying each ownership relationship.
- Written analysis comparing vector and list invalidation.
- Written analysis explaining the lifetime requirements of non-owning views.

### 6.6 Workload and practical completion

The practical allocations account for the complete 75-hour module estimate.

| Practical | Allocation |
| --- | ---: |
| P01 | 10 hours |
| P02 | 12 hours |
| P03 | 18 hours |
| P04 | 18 hours |
| P05 | 17 hours |
| **Total** | **75 hours** |

The practical allocations include reading, implementation, verification, evidence collection and deliverable writing.

D06 is integrated across the practicals and has no separate time allocation. Its preparation is distributed across P01–P05, with final integration included in P05 and earlier practical writing allocations.

The P05 additions must remain within the 17-hour allocation. If the pilot shows that the resource-catalogue design work requires additional time, its scope must be rebalanced without removing P05-T5, P05-T6 or P05-T7.

The workload estimate remains provisional until the pilot criteria in Section 9 have been evaluated.

## 7. Deliverables and Evidence

M02 has six deliverables.

| ID | Deliverable | Source practical | Required content |
| --- | --- | --- | --- |
| D01 | Object Lifetime Exercises | P01 | Storage-duration examples, lifetime analysis and construction/destruction evidence. |
| D02 | Pointer and Borrowing Exercises | P02 | Pointer, reference, value and borrowing examples with lifetime analysis. |
| D03 | RAII Resource Type | P03 | Resource-owning implementation, exception-unwinding evidence and exception-safety analysis. |
| D04 | Copy and Move Exercises | P04 | Instrumented copy/move examples, special-member analysis and vector reallocation evidence. |
| D05 | Resource Catalogue | P05 | Ownership model, smart-pointer use, views, invalidation experiments and lifecycle evidence. |
| D06 | Technical Report | P01–P05 | Integrated explanation and evidence demonstrating achievement of all M02 learning outcomes. |

D01–D05 are produced through their respective practicals. D06 integrates and explains evidence from all five practicals.

### 7.0 Evidence vocabulary

The following terms are used consistently throughout M02.

| Term | Definition |
| --- | --- |
| Source file | Complete, compilable source code submitted as evidence. |
| Execution log | Captured program output accompanied by the build command and run command used to produce it. |
| Written analysis | Learner-authored explanation addressing specified technical questions, design decisions or observations. |
| Diagram | Labelled visual representation of ownership, structure or relationships. |
| Prediction | Learner's stated expectation recorded before observing an experimental result. |

Every Execution log must include:

- The build command.
- The run command.
- The captured program output.

A code excerpt included to support an explanation is part of the Written analysis. It is not a separate evidence type.

A Prediction must be recorded before the learner observes the result. It is used where a practical explicitly requires a prediction, including P04-T8.

Evidence requirements in P01–P05 and E1–E11 use these canonical terms.

### 7.1 Learning outcome traceability

Every learning outcome must be supported by identifiable evidence.

| Learning outcome | Primary evidence |
| --- | --- |
| LO1 | D01 — storage-duration examples and Written analysis. |
| LO2 | D01 and D02 — lifetime boundaries, construction/destruction logs and lifetime-risk analysis. |
| LO3 | D02 — pointer, reference and value examples. |
| LO4 | D02, D03 and D05 — ownership and borrowing contracts, resource ownership and ownership diagrams. |
| LO5 | D03 — RAII implementation and resource-lifecycle Execution logs. |
| LO6 | D03 — resource-owning type and special-member-function analysis. |
| LO7 | D04 — copy/move examples and Written analysis of value categories and moved-from states. |
| LO8 | D03 and D05 — exclusive ownership, shared ownership and weak observation evidence. |
| LO9 | D04 — `std::move` and overload-selection experiments. |
| LO10 | D04 — P04-T8 vector reallocation experiments and `noexcept` analysis. |
| LO11 | D02 and D05 — non-owning view lifetime requirements and container invalidation experiments. |
| LO12 | D03 — basic and strong exception-guarantee experiments and Written analysis. |

D06 must bring together the evidence for LO1–LO12.

A learning outcome is not considered evidenced solely because a learner mentions its terminology. The submitted source, execution evidence, diagrams or written reasoning must demonstrate the required competence.

### 7.2 D06 Technical Report acceptance criteria

D06 is the integrating assessment for M02.

The report must use evidence from D01–D05 and demonstrate that the learner can reason about object lifetime, ownership, resource management and exception safety.

**Required report content**

The report must include:

1. An explanation of storage duration and object lifetime, with examples from D01.
2. An analysis of values, pointers, references and borrowing, with examples from D02.
3. An explanation of RAII and exclusive ownership, supported by D03.
4. An explanation of copy and move semantics, supported by D04.
5. An explanation of the role of `std::move` and the state of moved-from objects.
6. An explanation of the `noexcept` move-constructor experiment and vector reallocation.
7. An ownership model for the Resource Catalogue, supported by D05.
8. An explanation of the Document Editor shared-ownership scenario.
9. An explanation of strong ownership cycles and the role of `std::weak_ptr`.
10. An explanation of non-owning views and container invalidation.
11. An analysis distinguishing the basic, strong and no-throw exception guarantees.
12. A conclusion identifying the principal resource-lifecycle decisions and their justification.

**Acceptance conditions**

| ID | Acceptance condition |
| --- | --- |
| E1 | The report correctly distinguishes storage duration, object lifetime and resource lifetime. |
| E2 | The report identifies the lifetime risks associated with pointers, references, temporary objects and borrowed access. |
| E3 | The report explains RAII and demonstrates deterministic resource release. |
| E4 | The report distinguishes exclusive ownership, shared ownership and non-owning observation. |
| E5 | The report explains copy and move semantics, including the role of `std::move` and moved-from states. |
| E6 | The report explains the effect of a potentially throwing move constructor and the role of `noexcept` in vector reallocation. |
| E7 | The report justifies the use of `std::unique_ptr`, `std::shared_ptr` and `std::weak_ptr` in the submitted designs. |
| E8 | The report explains the ownership cycle and demonstrates why the weak-ownership correction permits destruction. |
| E9 | The report explains the lifetime requirements of `std::span` and `std::string_view`. |
| E10 | The report correctly explains the invalidation behaviour demonstrated by the vector and list experiments. |
| E11 | The report distinguishes the basic, strong and no-throw exception guarantees and supports its claims with the P03 evidence. |

**Evidence requirements**

The report must reference the relevant D01–D05 evidence.

The report must include the relevant source files, execution logs, written analysis and diagrams. Evidence must be traceable to its practical and task.

Execution logs must include their build command, run command and captured output.

Learners must distinguish standard guarantees from implementation-dependent observations. In particular, the report must not present a particular vector capacity-growth factor or constructor-call count as a universal C++ guarantee.

**Rejection conditions**

D06 must be returned for correction when any of the following applies:

- A required learning outcome has no supporting evidence.
- An execution log cannot be associated with its source file or build/run commands.
- An ownership diagram contradicts the submitted implementation.
- The report treats a non-owning view as an owner.
- The report claims that `std::weak_ptr` extends the managed object's lifetime.
- The report claims that `std::move` itself performs a move operation.
- The report demonstrates invalidation by dereferencing an invalidated handle.
- The report treats implementation-dependent observations as universal guarantees.
- The report claims a strong exception guarantee when observable state changes after failure.
- The report does not provide enough evidence to assess an acceptance condition.

D06 is accepted only when all acceptance conditions E1–E11 are assessable and supported by the submitted evidence.

## 8. Exit Criteria

A learner completes M02 when all of the following conditions are met:

1. D01–D05 are submitted with the required source files, execution logs and written analysis.
2. D06 is submitted and satisfies every acceptance condition E1–E11.
3. All learning outcomes LO1–LO12 are supported by identifiable evidence.
4. Ownership and borrowing relationships are explained correctly.
5. Resource-lifecycle behaviour is demonstrated through RAII and appropriate ownership facilities.
6. Copy and move behaviour is explained and supported by practical evidence.
7. Container invalidation is explained without executing invalid access.
8. Exception-safety claims are supported by the relevant controlled experiments.
9. No unresolved evidence defect prevents assessment of a learning outcome or D06 acceptance condition.

Completion is based on demonstrated competence and evidence, not on finishing within the estimated number of hours.

The 75-hour workload is an estimate and does not act as a time limit or penalty threshold.

M02 completion is a prerequisite for progression to the next module in accordance with `COURSE.md`.

## 9. Pilot Validation Criteria

M02 remains Proposed until its content and workload have been evaluated through a pilot and considered through the Programme approval process.

The pilot evaluates whether the module is technically correct, teachable, assessable and achievable within the estimated workload.

It does not change the module's status automatically.

### 9.1 Workload feasibility

**Objective**

Determine whether the 75-hour estimate is realistic for learners completing all five practicals and D06.

**Evidence collection**

Collect:

- Per-learner time logs for each practical.
- Time spent reading, implementing, compiling, verifying and preparing evidence.
- Instructor observation notes.
- D06 preparation and completion timestamps.
- Learner workload feedback and retrospective.
- Recorded reasons for practicals that exceed or fall below their allocations.

Time logs should use 30-minute granularity.

**Acceptance criteria**

The pilot should demonstrate:

- A total learner-effort median between 60 and 90 hours.
- At least 80% of learners completing the module within 52.5–97.5 hours.
- Practical medians within ±25% of their allocations.

The practical ranges are:

| Practical | Allocation | Acceptable median range |
| --- | ---: | ---: |
| P01 | 10 hours | 7.5–12.5 hours |
| P02 | 12 hours | 9–15 hours |
| P03 | 18 hours | 13.5–22.5 hours |
| P04 | 18 hours | 13.5–22.5 hours |
| P05 | 17 hours | 12.75–21.25 hours |

**Revision triggers**

Review the workload estimate when:

- The total learner-effort median falls outside 60–90 hours.
- More than 20% of learners fall outside the 52.5–97.5-hour range.
- A practical's median falls outside its acceptable range.
- Learners systematically spend substantially less time than allocated because required work is unclear or insufficient.
- P05's median exceeds 21.25 hours.
- D06 preparation cannot be completed within the distributed practical allocations.

The 75-hour estimate must remain provisional until pilot evidence supports retaining it.

### 9.2 Prerequisite readiness

**Objective**

Determine whether the Foundation Pathway and M01 provide sufficient preparation for M02.

**Evidence collection**

Collect:

- An unassessed entry diagnostic.
- Instructor records of prerequisite teaching required during M02.
- Learner use of the M02 Toolkit.
- Time spent on the Toolkit.
- Learner self-reports during weeks 1 and 3.
- Records of prerequisite gaps that block practical completion.

**Acceptance criteria**

- At least 80% of learners complete P01 without unplanned prerequisite teaching.
- The approximately two-hour Toolkit estimate is not systematically exceeded.
- No unaddressed prerequisite gap prevents learners from entering or completing the module.

**Revision triggers**

Review the prerequisite specification when:

- More than 20% of learners require unplanned prerequisite teaching to complete P01.
- Toolkit use consistently exceeds its estimated time.
- A missing prerequisite repeatedly blocks practical completion.
- Learners cannot use the required C++23 toolchain established in M01.

### 9.3 Technical correctness

**Objective**

Verify that the examples, practical instructions and expected outcomes are technically correct for the prescribed toolchain.

**Evidence collection**

Collect:

- Compiler and runtime reports.
- Complete build and run commands.
- Compiler versions and relevant configuration.
- Records of deviations from the prescribed toolchain.
- Records of implementation-dependent observations.
- Technical review notes for examples and practical tasks.

**Acceptance criteria**

- All prescribed examples compile without error on the prescribed toolchain.
- Observed behaviour matches the stated expected outcomes or is explicitly documented as implementation-dependent.
- Standard guarantees are distinguished from implementation-specific behaviour.
- No example requires undefined behaviour to demonstrate a lifetime or invalidation defect.
- Ownership and exception-safety explanations are technically accurate.

**Revision triggers**

Review the specification when:

- An example fails to compile on the prescribed toolchain.
- An expected result contradicts the relevant C++ guarantee.
- An implementation-dependent observation is presented as universal.
- An example requires undefined behaviour.
- An ownership or exception-safety explanation is incorrect or ambiguous.

### 9.4 Assessment effectiveness

**Objective**

Determine whether the deliverables and acceptance criteria provide sufficient evidence to assess LO1–LO12.

**Evidence collection**

Collect:

- Learner artefacts mapped to each learning outcome.
- Assessor notes on evidence quality.
- D06 assessment decisions against E1–E11.
- Records of rejected or returned submissions.
- Reasons for each rejection.
- Independent assessment records where two assessors are available.

**Acceptance criteria**

- Every learning outcome LO1–LO12 is evidenced by D01–D06.
- Every D06 acceptance condition E1–E11 is assessable.
- Assessment decisions are supported by submitted evidence.
- Where two assessors are available, the independent assessment target is at least 80% agreement.

Where two assessors are available, both independently assess the D06 submissions against the acceptance conditions in §7.2. Agreement is measured as the percentage of applicable acceptance-condition decisions on which both assessors reach the same result. The target is at least 80% agreement. Disagreements are recorded and reviewed to identify ambiguous criteria or inconsistent interpretation.

Where independent assessment is not feasible, inter-rater agreement is reported as not measured. This limitation must be recorded in the pilot outcome and must not be interpreted as evidence that assessment consistency has been established.

**Revision triggers**

Review the assessment design when:

- A learning outcome cannot be evidenced by the required deliverables.
- An acceptance condition cannot be assessed consistently.
- Evidence requirements are ambiguous.
- Independent assessment agreement falls below 80%.
- A recurring gap exists between an outcome and its mapped evidence.

### 9.5 Instructional clarity

**Objective**

Determine whether the specification gives learners enough information to complete the practicals without relying on undocumented assumptions.

**Evidence collection**

Collect:

- Learner questions and requests for clarification.
- Instructor observation notes.
- Records of additional explanations required.
- D06 rejection reasons.
- Learner feedback at the end of weeks 1 and 3 and at the end of the module.
- Repeated misunderstandings of terminology, requirements or expected evidence.

**Acceptance criteria**

- No core concept requires undocumented instructor support beyond the specification.
- Practical instructions are sufficient to identify required work and evidence.
- Learners can distinguish required outcomes from implementation-dependent observations.
- D06 rejection conditions are clear enough for learners to understand and correct deficiencies.

A D06 rejection condition triggered by more than 25% of submissions must be reviewed for ambiguity, instructional gaps or an unreasonable acceptance requirement.

**Revision triggers**

Review the specification when:

- A core concept repeatedly requires undocumented support.
- Learners cannot determine what evidence a practical requires.
- An acceptance condition is interpreted inconsistently.
- More than 25% of submissions trigger the same D06 rejection condition.
- The specification relies on prerequisite knowledge that is not defined in Section 3.

Quantitative results from a small cohort are descriptive pilot evidence, not statistically conclusive estimates of future cohort performance. Report the cohort size alongside all percentages and workload statistics. Where the cohort is smaller than five learners, identify the limited sample size as a material limitation when interpreting acceptance criteria.

### 9.6 Pilot evidence and outcome

**Recommended cohort**

A cohort of at least five learners is recommended. A cohort of eight to twelve learners is preferable where practical.

A smaller cohort may still provide useful qualitative evidence, but its quantitative results must be interpreted cautiously.

**Evidence package**

The pilot record must contain:

- Learner time logs.
- Entry diagnostic results.
- Instructor observation logs.
- Compiler and runtime reports.
- Learner practical submissions.
- D06 assessment records.
- Independent assessor records where available.
- Learner feedback.
- A summary of revision triggers and their resolution.

The pilot report must include:

- Cohort size.
- Total workload median and maximum.
- Practical workload medians.
- Percentage of learners within the total workload range.
- Prerequisite readiness observations.
- Technical correctness findings.
- Assessment effectiveness findings.
- Instructional clarity findings.
- Inter-rater agreement results or an explicit statement that agreement was not measured.
- Limitations affecting interpretation.
- Recommended specification changes.

**Outcome categories**

| Outcome | Meaning |
| --- | --- |
| Pass | All five validation areas meet their acceptance criteria. No unresolved revision trigger remains. The specification is ready for the Programme approval process. |
| Pass with observations | Essential acceptance criteria are met. Non-blocking improvements are recorded and assigned for consideration. The specification is ready for the Programme approval process. |
| Revision required | Systematic acceptance failures or unresolved revision triggers remain. The specification must be revised before another pilot or Programme approval. |

A Pass supports retaining the 75-hour estimate for Programme consideration. It does not make the estimate permanent or prevent subsequent revision when additional delivery evidence becomes available.

**Pilot boundaries**

The pilot:

- Is not a formal qualification.
- Is not a graduation requirement.
- Does not change the module's Proposed status automatically.
- Does not establish that the workload is confirmed before evidence is collected.
- Does not permit uncontrolled changes to learning outcomes or acceptance criteria during delivery.
- Does not replace the Programme approval process.
- Does not act as a substitute for delivery readiness.

Any changes to the module following the pilot must be recorded in the revision record.

## Revision Record

| Date | Change | Status |
| --- | --- | --- |
| 1 January 2027 | Consolidated M02 learning outcomes, prerequisites, toolkit, scope, workload interpretation, technical content, practicals, deliverables, evidence vocabulary, exit criteria and pilot validation criteria. | Proposed |
| 1 January 2027 | Added explicit temporary-lifetime and reference-lifetime requirements, shared-ownership justification, `weak_ptr` observation boundaries, vector reallocation and list erasure contrast, `noexcept` move-constructor experiment, and basic-versus-strong exception-safety evidence. | Proposed |
| 1 January 2027 | Added P05-T5 shared Document lifecycle checkpoints, P05-T6 ownership-cycle experiments and P05-T7 container invalidation contrast. | Proposed |
| 1 January 2027 | Standardised evidence vocabulary and refined pilot assessment agreement, small-cohort interpretation and provisional workload criteria. | Proposed |

**Current status:** Proposed. Pilot validation and Programme approval remain outstanding.
