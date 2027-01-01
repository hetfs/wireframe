# Foundation Pathway

The Foundation Pathway defines the entry-readiness requirements for the [Wireframe core programme](../COURSE.md). Learners must demonstrate the required competencies before progressing to the core curriculum.

## Scope

The pathway accommodates learners with any level of experience, including complete beginners. Progression is competency-based, not attendance-based or time-based.

| Property | Requirement |
|---|---|
| Standard duration | 6 weeks at 10 hours per week (60 hours) |
| Language | C++23 |
| Environment | Linux |
| Primary compiler | Clang (mandatory) |
| Compatibility compiler | GCC (supplementary) |
| Debugger | LLDB (standard); GDB (accepted) |
| Tool versions | [`versions.env`](../tooling/versions.env) |
| Mandatory projects | 3 |
| Mandatory competencies | 28 |

The pathway precedes the 17-module core programme, which has a 72-week planning baseline. The combined planning baseline is 78 weeks. These figures are planning estimates, not completion deadlines or limits.

Learners study only competencies they have not yet demonstrated. All three projects remain mandatory, regardless of prior experience.

The pathway excludes advanced templates, in-depth move semantics, allocators, concurrency, system-call programming, networking, databases, performance engineering and deployment.

## Weekly Pathway

| Week | Focus | Deliverable |
|---|---|---|
| 1 | Shared diagnostic and individual learning plan | Competency profile |
| 2 | Linux setup, compilation, syntax, control flow, functions and references | Simple Calculator |
| 3 | Standard library, classes, object lifetime, RAII and multi-file builds | Personal Expense Calculator; start Inventory Counter |
| 4 | Filesystem, shell, permissions, processes and Git | Basic Inventory Counter; LNX-01, LNX-03 and LNX-04 demonstrations |
| 5 | Clang diagnostics, CMake, Ninja, testing, debugging and documentation | Built and tested projects |
| 6 | Summative assessment and feedback | Assessment record |

The weekly sequence provides a standard learning plan. It does not require learners to repeat competencies they have already demonstrated.

## Programming Gaps

Learners who need additional introductory programming instruction may use relevant lessons from the independent HETFS C Programming programme.

| Competency gap | Reference | Scope |
|---|---|---|
| Problem decomposition | [Module 01, Lesson 02](https://github.com/hetfs/C-programming/blob/main/module-01/02-problem-solving.md) | Problem analysis, inputs, outputs and constraints |
| Algorithms | [Module 01, Lesson 04](https://github.com/hetfs/C-programming/blob/main/module-01/04-algorithms.md) | Algorithms, pseudocode and flowcharts |
| Variables and data | [Module 01, Lesson 11](https://github.com/hetfs/C-programming/blob/main/module-01/11-variables-operators.md) | Variables, data and operators |
| Control flow | [Module 01, Lesson 12](https://github.com/hetfs/C-programming/blob/main/module-01/12-conditionals-loops.md) | Conditions, decisions and loops |
| Functions | [Module 01, Lesson 13](https://github.com/hetfs/C-programming/blob/main/module-01/13-functions.md) | Declarations, parameters and return values |
| Input validation | [Module 01, Lesson 15](https://github.com/hetfs/C-programming/blob/main/module-01/15-arguments-validation.md) | Validation, error handling and program outcomes |
| Testing | [Module 01, Lesson 16](https://github.com/hetfs/C-programming/blob/main/module-01/16-testing.md) | Test design and test cases |
| Debugging | [Module 02, Lesson 08](https://github.com/hetfs/C-programming/blob/main/module-02/08-debugging.md) | Debugging workflow and defect investigation |

These references provide supplementary instruction. Their C-specific code and exercises do not replace Wireframe's C++23 learning outcomes or assessment requirements.

- External study is outside the 60-hour pathway allocation.
- Completing a reference lesson does not establish competency.
- Completing the C Programming programme is not a prerequisite.
- C++ project structure, compilation and linking are taught and assessed within Wireframe.

## Mandatory Projects

All three projects are required. Each project must be implemented in C++23 and must include appropriate input validation.

| Project | Required behaviour | Excluded scope |
|---|---|---|
| Simple Calculator | Perform four arithmetic operations; reject invalid numbers, operators and division by zero; repeat until the user exits | Expression parsing, graphical interface |
| Personal Expense Calculator | Store up to 20 entries containing a description and amount; list entries; calculate total, average, highest and lowest amounts; reject invalid input | Persistence, financial APIs |
| Basic Inventory Counter | Store up to 20 records containing a name and quantity; list records; calculate total quantity and identify zero-stock items; reject invalid input; use classes | Persistence, networking |

The [project acceptance tests](assessment.md#project-acceptance-tests) define the required project behaviour and verification conditions.

Submit the following evidence for each project:

- Source code.
- Build configuration.
- Clang build output.
- Execution and test results.
- Relevant debugging evidence.
- Git history.
- Basic project documentation.

Projects provide supporting evidence for competency decisions. A working project or successful build does not, by itself, establish competency.

## Mandatory Competencies

The pathway has 28 mandatory competencies across programming, C++ and Linux.

A competency marked **Separate** requires a standalone practical demonstration. All other competencies are assessed through the mandatory projects and Week 6 assessment.

### Programming

| ID | Competency | Required evidence |
|---|---|---|
| PRG-01 | Problem decomposition | Analysis of a small problem |
| PRG-02 | Algorithms | Correct algorithm for an unfamiliar basic problem |
| PRG-03 | Variables and data | Appropriate selection and use of data types |
| PRG-04 | Control flow | Implementation covering relevant cases |
| PRG-05 | Functions | Function-based implementation |
| PRG-06 | Input and output | Verified output and input validation |
| PRG-07 | Debugging | Diagnosis, explanation and correction of a defect |
| PRG-08 | Testing | Normal, boundary and invalid-input tests |

### C++

| ID | Competency | Required evidence |
|---|---|---|
| CPP-01 | Syntax | Correct, compiling C++ code |
| CPP-02 | Program structure | Organised source code and explanation |
| CPP-03 | Functions | Appropriate parameters and return values |
| CPP-04 | References | Implementation and explanation of references |
| CPP-05 | Standard library | Appropriate use of `std::string` and `std::vector` |
| CPP-06 | Classes | Working class-based implementation |
| CPP-07 | Object lifetime | Demonstration and explanation of object lifetime |
| CPP-08 | RAII | Use `std::ofstream` in a limited scope and explain when the file opens and closes |
| CPP-09 | Compilation and linking | Multi-file build with documented commands |

### Linux

| ID | Competency | Required evidence |
|---|---|---|
| LNX-01 | Filesystem | **Separate:** navigate, find, create and copy files |
| LNX-02 | Shell | Execute commands with appropriate arguments |
| LNX-03 | Permissions | **Separate:** inspect, change and verify file permissions |
| LNX-04 | Processes | **Separate:** find a process, inspect it and explain its state |
| LNX-05 | Git | Clone a repository, commit changes and inspect history |
| LNX-06 | Compilation | Build C++ code with Clang |
| LNX-07 | Diagnostics | Identify and correct a compilation problem using compiler diagnostics |
| LNX-08 | Build tools | Configure and build a project with CMake and Ninja |
| LNX-09 | Testing | Run tests and explain failures |
| LNX-10 | Debugging | Pause execution, inspect program state and confirm a fix |
| LNX-11 | Documentation | Find, cite and apply relevant technical references |

## Assessment

### Diagnostic Assessment

One shared diagnostic records an initial result for every competency. It identifies demonstrated competencies and gaps that require instruction or further evidence.

| Section | Competencies |
|---|---|
| D01 Problem solving | PRG-01–02 |
| D02 Programming | PRG-03–06 |
| D03 C++ foundations | CPP-01–05 |
| D04 Objects and builds | CPP-06–09 |
| D05 Linux fundamentals | LNX-01–05 |
| D06 Workflows | LNX-06–11, PRG-07–08 |

Diagnostic results guide the learning plan. They do not replace the evidence required for final competency decisions.

### Week 6 Summative Assessment

The approved Week 6 allocation is 10 hours.

| Activity | Allocation |
|---|---:|
| Simple Calculator modification | 75 minutes |
| Personal Expense Calculator modification | 75 minutes |
| Basic Inventory Counter modification | 75 minutes |
| Technical workflow and outstanding competencies | 135 minutes |
| Explanation and demonstration | 120 minutes |
| Assessor review and feedback | 120 minutes |
| **Total** | **600 minutes (10 hours)** |

Assessment requirements:

- Each project modification is an unseen task completed independently under assessor observation.
- Task variants must be equivalent in competency coverage, complexity, time allowance and assessment conditions.
- The learner must build, test, verify and explain each modification.
- Competencies not demonstrated through project modifications are assessed in the technical workflow block. This includes the standalone RAII demonstration.
- PRG-07 and LNX-10 use controlled, assessor-provided defects.
- Valid Week 4 evidence is retained and does not need to be repeated unless there is a documented reason to question its validity.
- The assessor records a separate decision for every competency.
- Assessment may be extended or targeted reassessment arranged when reliable evidence cannot be collected within the approved allocation.

The [assessment specification](assessment.md) defines individual pass conditions, evidence requirements, project acceptance tests, the pilot protocol and the assessment evidence record.

### Assessment Conditions

Permitted resources:

- Official technical documentation.
- Approved learning references.
- Compilers and build tools.
- Testing tools.
- Debugging tools.

The following are not permitted during assessed work:

- AI-generated, AI-completed, AI-debugged or AI-modified assessed work.
- Solutions or task-specific implementation guidance from other people.

AI-assisted learning and feedback are permitted during instruction. These assessment conditions also apply to the Week 4 Linux demonstrations.

## Remediation

Learners who do not demonstrate a competency must complete targeted remediation.

- Reassess only unmet competencies.
- Use an equivalent but different assessment task.
- Preserve the original assessment criteria and independence conditions.
- Record new evidence and link it to the original decision.
- There is no fixed attempt limit.
- Remediation may extend beyond the standard 60-hour allocation.

A learner does not need to repeat an entire project or reassess competencies already demonstrated with valid evidence.

## Progression

Entry to the Wireframe core programme requires:

1. Completion and submission of all three mandatory projects.
2. A **Competent** decision for all 28 mandatory competencies.

Competency decisions are independent. A stronger result in one competency cannot compensate for an unmet requirement in another.

Attendance, completion of the six-week schedule and project submission do not independently establish readiness.

Early progression is permitted when all requirements have been demonstrated. Completing six weeks does not automatically qualify a learner for entry to the core programme.

## Status

**Approved**

- Six-week standard foundation pathway.
- Three mandatory projects.
- Twenty-eight mandatory competencies.
- Week 6 assessment allocation of 600 minutes.
- Assessment requirements and pilot protocol.

**Planned**

- Private, equivalent project-modification variants.
- Private, equivalent reassessment variants.

**Unresolved**

- Execute the assessment pilot.
- Validate whether the approved Week 6 allocation supports reliable competency decisions within the defined assessment conditions.
