# Foundation Pathway

Defines the entry-readiness requirements for the Wireframe Systems Engineering Programme.

## Scope

For learners with any level of experience, including none. Learners progress by demonstrating competencies, not by completing weeks.

| Property | Requirement |
| --- | --- |
| Standard duration | 6 weeks at 10 hours (60 hours) |
| Language | C++ |
| Environment | Linux |
| Compiler | Clang (mandatory), GCC (supplementary) |
| Mandatory projects | 3 |
| Mandatory competencies | 28 |

The pathway precedes the 17-module core programme (72-week planning baseline). The combined planning baseline is 78 weeks. Neither figure is a completion cap.

Excluded: advanced templates, in-depth move semantics, allocators, concurrency, system-call programming, networking, databases, performance engineering and deployment.

## Weekly pathway

| Week | Focus | Deliverable |
| --- | --- | --- |
| 1 | Shared diagnostic and learning plan | Competency profile |
| 2 | Linux setup, compilation, syntax, control flow, functions, references | Simple Calculator |
| 3 | Standard library, classes, object lifetime, RAII, multi-file builds | Personal Expense Calculator; start Inventory Counter |
| 4 | Filesystem, shell, permissions, processes, Git | Basic Inventory Counter; LNX-01, 03, 04 demonstrations |
| 5 | Clang diagnostics, CMake, Ninja, testing, debugging, documentation | Built and tested projects |
| 6 | Summative assessment and feedback | Assessment record |

Learners study only what they have not demonstrated. All three projects remain mandatory.

## Programming gaps

Use the relevant lessons in the independent HETFS C Programming programme:

| Gap | Lessons |
| --- | --- |
| Problem solving | [Module 01](https://github.com/hetfs/C-programming/tree/main/module-01): 01–02 |
| Algorithms | Module 01: 04 |
| Variables, control flow, functions | Module 01: 11–13 |
| Headers, input, testing, build tools | Module 01: 14–16 |
| Debugging | [Module 02](https://github.com/hetfs/C-programming/tree/main/module-02): 08–09 |

- External study is outside the 60 hours.
- Completing lessons does not establish competency.
- Completing the C programme is not a prerequisite.

## Projects

| Project | Required behaviour | Excluded |
| --- | --- | --- |
| Simple Calculator | Four arithmetic operations; reject invalid numbers, operators and division by zero; repeat until exit | Expression parsing, GUI |
| Personal Expense Calculator | Up to 20 entries (description, amount); list, total, average, highest, lowest; reject invalid input | Persistence, financial APIs |
| Basic Inventory Counter | Up to 20 records (name, quantity); list, total, zero-stock items; reject invalid input; use classes | Persistence, networking |

## Competencies

"Separate" means a standalone practical demonstration. All others are assessed through the projects and integrated assessment.

### Programming

| ID | Competency | Required evidence |
| --- | --- | --- |
| PRG-01 | Problem decomposition | Independent analysis of a small problem |
| PRG-02 | Algorithms | Correct algorithm for an unfamiliar basic problem |
| PRG-03 | Variables and data | Independent use of appropriate types |
| PRG-04 | Control flow | Implementation covering relevant cases |
| PRG-05 | Functions | Independent function-based implementation |
| PRG-06 | Input and output | Verified output and input validation |
| PRG-07 | Debugging | Defect diagnosis, explanation and fix |
| PRG-08 | Testing | Normal, boundary and invalid-input tests |

### C++

| ID | Competency | Required evidence |
| --- | --- | --- |
| CPP-01 | Syntax | Independently written program |
| CPP-02 | Program structure | Organised source and explanation |
| CPP-03 | Functions | Parameters and return values |
| CPP-04 | References | Implementation and explanation |
| CPP-05 | Standard library | Use of `std::string` and `std::vector` |
| CPP-06 | Classes | Working class-based implementation |
| CPP-07 | Object lifetime | Demonstration and explanation |
| CPP-08 | RAII | Introductory example and explanation |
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
| LNX-08 | Build tools | Build with CMake and Ninja |
| LNX-09 | Testing | Run tests and explain failures |
| LNX-10 | Debugging | Investigate and correct a defect |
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

| Activity | Hours |
| --- | ---: |
| Independent practical assessment | 6 |
| Explanation and demonstration | 2 |
| Assessor review and feedback | 2 |

Extend assessment if evidence cannot be collected reliably. Valid Week 4 evidence is retained.

### Conditions

Official documentation, approved references, compilers, and testing and debugging tools are permitted. AI or human help with implementing or debugging assessed work is not. AI may support learning.

### Project evidence

Submit source, build configuration, Clang build output, execution results, test results, debugging evidence, Git history and basic documentation. Explain and demonstrate the work.

## Decisions

Assess execution, understanding, independence and verification.

| Outcome | Meaning |
| --- | --- |
| Competent | All criteria met with attributable evidence |
| Not Yet Competent | One or more criteria not met |
| Insufficient Evidence | A reliable decision is not possible |

Record the competency ID, activity, evidence reference, conditions, observations, decision and feedback. Accepted evidence stays valid unless there is a documented concern.

## Remediation

- Reassess only unmet competencies, using an equivalent but different task.
- Keep the same criteria and independence conditions.
- Record new evidence and link the original decision.
- There is no attempt limit. Remediation may extend beyond 60 hours.

## Progression

Entry to the core programme requires all three projects and **Competent** for all 28 competencies. Scores do not compensate across competencies. Early progression is permitted.

## Status

**Planned**

- Tool versions will come from `tooling/versions.env`; verify the file before relying on it.
- Update the [curriculum overview](../docs/index.md), which describes a 51-week programme.

**Unresolved**

- Observable pass criteria for each competency.
- How independence is verified for project code written during instruction.
- Availability of the referenced C Programming lessons.
