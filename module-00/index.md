# Foundation Pathway

Defines the entry-readiness requirements for the [Wireframe core programme](../COURSE.md).

## Scope

For learners with any level of experience, including none. Learners progress by demonstrating competencies, not by completing weeks.

| Property | Requirement |
| --- | --- |
| Standard duration | 6 weeks at 10 hours (60 hours) |
| Language | C++23 |
| Environment | Linux |
| Compiler | Clang (mandatory), GCC (supplementary) |
| Debugger | LLDB (standard), GDB (accepted); versions in [`versions.env`](../tooling/versions.env) |
| Mandatory projects | 3 |
| Mandatory competencies | 28 |

The pathway precedes the 17-module core programme (72-week planning baseline). The combined planning baseline is 78 weeks. Neither figure is a completion cap.

Excluded: advanced templates, in-depth move semantics, allocators, concurrency, system-call programming, networking, databases, performance engineering and deployment.

## Weekly pathway

| Week | Focus | Deliverable |
| --- | --- | --- |
| 1 | Shared diagnostic and learning plan | Competency profile |
| 2 | Linux setup, compilation, syntax, control flow, functions and references | Simple Calculator |
| 3 | Standard library, classes, object lifetime, RAII and multi-file builds | Personal Expense Calculator; start Inventory Counter |
| 4 | Filesystem, shell, permissions, processes and Git | Basic Inventory Counter; LNX-01, LNX-03 and LNX-04 demonstrations |
| 5 | Clang diagnostics, CMake, Ninja, testing, debugging and documentation | Built and tested projects |
| 6 | Summative assessment and feedback | Assessment record |

Learners study only what they have not demonstrated. All three projects remain mandatory.

## Programming gaps

Use relevant lessons from the independent HETFS C Programming programme when additional introductory study is needed.

| Competency gap | Reference | Scope |
| --- | --- | --- |
| Problem decomposition | [Module 01, Lesson 02](https://github.com/hetfs/C-programming/blob/main/module-01/02-problem-solving.md) | Problem analysis, inputs, outputs and constraints |
| Algorithms | [Module 01, Lesson 04](https://github.com/hetfs/C-programming/blob/main/module-01/04-algorithms.md) | Algorithms, pseudocode and flowcharts |
| Variables and data | [Module 01, Lesson 11](https://github.com/hetfs/C-programming/blob/main/module-01/11-variables-operators.md) | Variables, data and operators |
| Control flow | [Module 01, Lesson 12](https://github.com/hetfs/C-programming/blob/main/module-01/12-conditionals-loops.md) | Conditions, decisions and loops |
| Functions | [Module 01, Lesson 13](https://github.com/hetfs/C-programming/blob/main/module-01/13-functions.md) | Declarations, parameters and return values |
| Input validation | [Module 01, Lesson 15](https://github.com/hetfs/C-programming/blob/main/module-01/15-arguments-validation.md) | Validation, error handling and program outcomes |
| Testing | [Module 01, Lesson 16](https://github.com/hetfs/C-programming/blob/main/module-01/16-testing.md) | Test design and test cases |
| Debugging | [Module 02, Lesson 08](https://github.com/hetfs/C-programming/blob/main/module-02/08-debugging.md) | Debugging workflow and defect investigation |

The C-specific code and exercises are supplementary. Learners demonstrate programming competencies in C++23.

- External study is outside the 60 hours.
- Completing lessons does not establish competency.
- Completing the C Programming programme is not a prerequisite.
- C++ project structure, compilation and linking are taught and assessed through Wireframe.

## Projects

| Project | Required behaviour | Excluded |
| --- | --- | --- |
| Simple Calculator | Four arithmetic operations; reject invalid numbers, operators and division by zero; repeat until exit | Expression parsing, GUI |
| Personal Expense Calculator | Up to 20 entries (description, amount); list, total, average, highest and lowest; reject invalid input | Persistence, financial APIs |
| Basic Inventory Counter | Up to 20 records (name, quantity); list, total and zero-stock items; reject invalid input; use classes | Persistence, networking |

See the [project acceptance tests](assessment.md#project-acceptance-tests).

Submit for each project: source, build configuration, Clang build output, execution and test results, debugging evidence, Git history and basic documentation.

Projects are supporting evidence. A working project does not by itself establish competency.

## Competencies

"Separate" means a standalone practical demonstration. All other competencies are assessed through the projects and Week 6 assessment.

### Programming

| ID | Competency | Required evidence |
| --- | --- | --- |
| PRG-01 | Problem decomposition | Analysis of a small problem |
| PRG-02 | Algorithms | Correct algorithm for an unfamiliar basic problem |
| PRG-03 | Variables and data | Use of appropriate types |
| PRG-04 | Control flow | Implementation covering relevant cases |
| PRG-05 | Functions | Function-based implementation |
| PRG-06 | Input and output | Verified output and input validation |
| PRG-07 | Debugging | Defect diagnosis, explanation and fix |
| PRG-08 | Testing | Normal, boundary and invalid-input tests |

### C++

| ID | Competency | Required evidence |
| --- | --- | --- |
| CPP-01 | Syntax | Correct, compiling code |
| CPP-02 | Program structure | Organised source and explanation |
| CPP-03 | Functions | Parameters and return values |
| CPP-04 | References | Implementation and explanation |
| CPP-05 | Standard library | Use of `std::string` and `std::vector` |
| CPP-06 | Classes | Working class-based implementation |
| CPP-07 | Object lifetime | Demonstration and explanation |
| CPP-08 | RAII | Use `std::ofstream` in a limited scope and explain when the file opens and closes |
| CPP-09 | Compilation and linking | Multi-file build with documented commands |

### Linux

| ID | Competency | Required evidence |
| --- | --- | --- |
| LNX-01 | Filesystem | **Separate:** navigate, find, create and copy files |
| LNX-02 | Shell | Commands with arguments |
| LNX-03 | Permissions | **Separate:** inspect, change and verify permissions |
| LNX-04 | Processes | **Separate:** find a process, inspect it and explain |
| LNX-05 | Git | Clone, commit and inspect history |
| LNX-06 | Compilation | Build C++ with Clang |
| LNX-07 | Diagnostics | Fix a compilation problem from diagnostics |
| LNX-08 | Build tools | Configure and build with CMake and Ninja |
| LNX-09 | Testing | Run tests and explain failures |
| LNX-10 | Debugging | Pause execution, inspect state and confirm a fix |
| LNX-11 | Documentation | Find, cite and apply references |

## Assessment

### Diagnostic

One shared diagnostic records a result for each competency.

| Section | Competencies |
| --- | --- |
| D01 Problem solving | PRG-01–02 |
| D02 Programming | PRG-03–06 |
| D03 C++ foundations | CPP-01–05 |
| D04 Objects and builds | CPP-06–09 |
| D05 Linux fundamentals | LNX-01–05 |
| D06 Workflows | LNX-06–11, PRG-07–08 |

### Week 6

The approved Week 6 allocation is 10 hours.

| Activity | Allocation |
| --- | ---: |
| Simple Calculator modification | 75 minutes |
| Personal Expense Calculator modification | 75 minutes |
| Basic Inventory Counter modification | 75 minutes |
| Technical workflow and outstanding competencies | 135 minutes |
| Explanation and demonstration | 120 minutes |
| Assessor review and feedback | 120 minutes |
| **Total** | **600 minutes (10 hours)** |

Assessment requirements:

- Each project modification is an unseen task, completed independently and observed by an assessor.
- Variants are equivalent and assess only the foundation competencies specified for each task.
- Each variant must preserve the same competency coverage, complexity, time allowance and assessment conditions as its equivalent.
- The learner builds, tests, verifies and explains each change.
- Competencies not demonstrated through the project modifications, including the RAII demonstration, are assessed in the technical workflow block.
- PRG-07 and LNX-10 use controlled, assessor-provided defects.
- Valid Week 4 evidence is retained and does not need to be repeated without a documented reason to question its validity.
- The assessor records a separate decision for every competency.
- Extend the assessment or arrange targeted reassessment if reliable evidence cannot be collected within the allocation.

The [assessment specification](assessment.md) defines the individual pass conditions, evidence requirements, project acceptance tests, pilot protocol and evidence record.

### Assessment conditions

- Permitted: official documentation, approved references, compilers, build tools, testing tools and debugging tools.
- Not permitted: AI generating, completing, debugging or modifying assessed work.
- Not permitted: solutions or task-specific implementation guidance from other people.
- AI-assisted learning and feedback are permitted during instruction.
- These conditions also apply to the Week 4 Linux demonstrations.

## Remediation

- Reassess only unmet competencies, using an equivalent but different task.
- Keep the same criteria and independence conditions.
- Record new evidence and link the original decision.
- There is no attempt limit. Remediation may extend beyond 60 hours.

## Progression

Entry to the core programme requires all three projects and **Competent** for all 28 competencies.

Scores do not compensate across competencies. Attendance, course completion and project submission do not independently establish competency.

Early progression is permitted when all requirements have been demonstrated. Completing six weeks does not automatically qualify a learner for progression.

## Status

**Approved**

- Six-week standard foundation pathway.
- Three mandatory projects and 28 mandatory competencies.
- Week 6 allocation of 600 minutes.
- Assessment and pilot protocol.

**Planned**

- Private, equivalent modification and reassessment variants.

**Unresolved**

- Execute the assessment pilot and validate whether the approved Week 6 allocation supports reliable competency decisions.
