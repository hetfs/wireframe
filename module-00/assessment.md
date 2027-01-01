# Foundation Assessment Specification

Defines how the [Foundation Pathway](index.md) competencies and projects are assessed. Assessment conditions, Week 6 allocation, remediation, reassessment and progression requirements are set here.

## Decision rules

Decide each competency separately.

| Outcome | Rule |
| --- | --- |
| Competent | The pass condition is met independently, explained and verified, with attributable evidence |
| Not Yet Competent | A fail condition occurs, or the pass condition is not met |
| Insufficient Evidence | The assessor cannot observe or attribute enough to decide |

Permitted documentation lookup is not a failure. The learner may correct mistakes within the allotted time.

## Assessment controls

- Unfamiliar tasks stay at foundation level and test only the competencies stated for that task.
- PRG-07 and LNX-10 use controlled, assessor-provided defects with observable expected behaviour.

## Assessment coverage

| Primary assessment | Competencies |
| --- | --- |
| Calculator modification | PRG-03, PRG-04, PRG-06, CPP-01, CPP-03 |
| Expense Calculator modification | PRG-05, PRG-08, CPP-04, CPP-05 |
| Inventory Counter modification | PRG-01, PRG-02, CPP-02, CPP-06 |
| Technical workflow block | PRG-07, CPP-07–09, LNX-02, LNX-05–11 |
| Week 4 practical | LNX-01, LNX-03, LNX-04 |

Each variant must require evidence for its listed competencies. Other attributable evidence may also count.

## Variant requirements

Each private variant records its ID, competency IDs, starting state, required change, test cases, time allowance, permitted help and assessor notes. Review it before use. Equivalent variants keep the same competencies, complexity, time and conditions.

## Programming

| ID | Pass when the learner | Evidence | Fails if |
| --- | --- | --- | --- |
| PRG-01 | Identifies the required inputs, outputs, constraints and principal steps for an unfamiliar task | Written breakdown and explanation | A required input, output or constraint is omitted or misunderstood |
| PRG-02 | Produces finite, ordered algorithm steps for an unfamiliar basic problem and correctly traces them against supplied normal, boundary and relevant invalid cases | Pseudocode and completed traces | A required case gives a wrong result, or the algorithm cannot reach a valid termination |
| PRG-03 | Selects data types that represent the required values and range without unintended loss, and explains the selection | C++ source and explanation | A type cannot represent a required value, or the selection cannot be explained |
| PRG-04 | Implements the required decisions and repetition, including boundary and termination conditions | C++ source and test results | A required condition, branch, loop boundary or termination behaves incorrectly |
| PRG-05 | Separates distinct responsibilities into functions with clear parameters and return values where appropriate | C++ source and explanation | Responsibilities are not separated, a function gives a wrong result, or its interface cannot be explained |
| PRG-06 | Reads the required input, rejects invalid values without corrupting accepted data, and displays the required output | Observed execution and test results | Output is missing or wrong, invalid input is accepted, or the program crashes or cannot continue |
| PRG-07 | Reproduces an assessor-provided defect, identifies its cause, explains the correction and verifies it | Observed session, defect description and corrected test result | The cause is unexplained, the defect remains or verification is missing |
| PRG-08 | Runs normal, boundary and invalid-input tests, compares actual with expected results and records discrepancies | Test cases, expected and actual results | A category is omitted, results are not compared or discrepancies are missed |

## C++

| ID | Pass when the learner | Evidence | Fails if |
| --- | --- | --- | --- |
| CPP-01 | Writes and builds valid C++23 with the configured Clang | Source and build output | The source does not compile |
| CPP-02 | Organises a multi-file project with appropriate declarations, definitions and entry point, and explains where changes belong | Project tree, source and explanation | The structure prevents a build, or the role of the main files cannot be explained |
| CPP-03 | Defines, calls and uses functions with appropriate parameters and return values | Source and observed execution | A function has a wrong interface, call or result |
| CPP-04 | Uses a non-`const` reference to modify a caller-owned object and a `const` reference to read one, and explains the difference | Source, execution and explanation | Either use is incorrect, or reference and copy behaviour cannot be distinguished |
| CPP-05 | Uses `std::string` for text and `std::vector` for a collection, storing, accessing and processing contents correctly | Source and test results | Values are wrong, or access is out of range |
| CPP-06 | Defines and uses a class with data members, a constructor and member functions for a required part of the application | Source and demonstration | The class is unused, does not represent the required data or behaviour, or does not work |
| CPP-07 | Predicts and explains when a local object is constructed and destroyed in a demonstrated scope | Demonstration and explanation | The prediction or explanation is wrong |
| CPP-08 | Uses `std::ofstream` in a limited scope, checks that the file opened and explains how destruction at scope exit releases it | Source, execution and explanation | Open failure is unhandled, or acquisition and release are misexplained |
| CPP-09 | Builds and links a working multi-file program and explains compilation versus linking | Source, commands and build output | The build fails, or the two stages are confused |

## Linux

| ID | Pass when the learner | Evidence | Fails if |
| --- | --- | --- | --- |
| LNX-01 | Navigates a supplied workspace, locates files, creates a directory and copies files into the required structure | Terminal session and verified structure | An operation fails, the structure is wrong or unrelated files change |
| LNX-02 | Runs shell commands with the required options, arguments and quoting | Terminal session and results | Arguments are misinterpreted or the result is wrong |
| LNX-03 | Inspects permissions, applies the requested state and verifies owner, group and other bits | Before and after output, explanation | Permissions differ from the request or are broader |
| LNX-04 | Finds a specified process, identifies its PID and explains the relevant information | Terminal session and explanation | Wrong process or PID, or the output cannot be explained |
| LNX-05 | Clones the supplied repository, makes the change, commits it and inspects history | Repository state and history | The change is not committed or the history cannot be explained |
| LNX-06 | Compiles and runs a C++23 program with Clang in the supplied environment | Commands and output | Compilation fails or the program does not run as required |
| LNX-07 | Explains a supplied diagnostic, corrects its cause and rebuilds without hiding or suppressing it | Diagnostic, correction and rebuild output | The cause is unexplained, the fix fails or the diagnostic is only suppressed |
| LNX-08 | Configures with CMake and builds with Ninja from a clean build directory | `CMakeLists.txt`, commands and output | Configuration or build fails |
| LNX-09 | Runs supplied tests, identifies a failure and explains what it indicates | Test output and explanation | Tests are not run, a failure is missed or the result is misread |
| LNX-10 | Uses LLDB, or GDB as the accepted alternative, to pause execution, inspect relevant state and verify a correction | Debugging session and explanation | State cannot be inspected or the correction is not demonstrated |
| LNX-11 | Locates authoritative documentation for a supplied task and applies the guidance correctly | Reference, action and verified result | The source is not authoritative or relevant, or is misapplied |

## Project acceptance tests

Each program must build cleanly as C++23 with the configured Clang, CMake and Ninja toolchain. Invalid input must produce a message and let the user continue. Passing these tests does not by itself establish any competency.

### Simple Calculator

Division is numeric and supports fractional results.

| Case | Expected |
| --- | --- |
| `6 + 2`, `6 - 2`, `6 * 2`, `6 / 2` | `8`, `4`, `12`, `3` |
| `7 / 2` | `3.5` |
| `5 / 0` | Rejected |
| Operator `%` | Rejected |
| `abc` or `12abc` as a numeric value | Rejected |
| Exit command after several calculations | Clean exit |

### Personal Expense Calculator

| Case | Expected |
| --- | --- |
| Amounts 10, 20, 30 | Total 60, average 20, highest 30, lowest 10 |
| Duplicate description | Both accepted |
| Zero, negative or non-numeric amount | Rejected |
| Empty or whitespace-only description | Rejected |
| 20th entry | Accepted |
| 21st entry | Rejected; existing entries kept |
| No entries | Shows "no entries"; no statistics |

### Basic Inventory Counter

| Case | Expected |
| --- | --- |
| Quantities 5, 0, 3 | Total 8; the zero item listed |
| Duplicate item names | Both accepted and retained separately |
| `Bolt` and `bolt` | Both accepted and retained separately |
| Negative, decimal or non-numeric quantity | Rejected |
| Empty or whitespace-only name | Rejected |
| 20th record | Accepted |
| 21st record | Rejected; existing records kept |
| No records | Shows "no entries" |

Duplicates are never merged or discarded. Each counts toward the total and the 20-record limit.

## Timing pilot

The approved Week 6 allocation is the starting point for the pilot.

| Assessment block | Allocation |
| --- | ---: |
| Calculator modification | 75 minutes |
| Expense Calculator modification | 75 minutes |
| Inventory Counter modification | 75 minutes |
| Technical workflow | 135 minutes |
| Explanation and demonstration | 120 minutes |
| Assessor review and feedback | 120 minutes |
| **Total** | **600 minutes (10 hours)** |

The 600-minute allocation defines learner assessment time. Record assessor time separately. Assessor observation and evidence recording should occur within the corresponding assessment block where practicable. Any additional elapsed time must be recorded separately and must not be counted as learner assessment time.

Run the pilot with at least three learners who have different starting levels. Record each learner's starting level and the evidence used to establish it.

For each learner and assessment block, record:

- Time used by the learner.
- Time used by the assessor for observation and evidence records.
- Competencies left as Insufficient Evidence, and why.
- Unclear instructions or environment problems.

Keep learner time and assessor time separate. Record the actual time for each block rather than only the overall assessment duration.

The timing is validated when every learner's competencies can be decided reliably within the approved allocation. Each competency must receive a decision of Competent or Not Yet Competent, supported by sufficient evidence.

An Insufficient Evidence outcome is a valid assessment decision but does not establish competency or demonstrate successful timing validation.

If the allocation does not provide enough time to make reliable decisions, revise the timing or assessment tasks and pilot again. Do not lower, remove or weaken competency pass conditions to fit the allocation.

## Evidence record

| Field | Entry |
| --- | --- |
| Learner and assessor | |
| Learner starting level and supporting evidence | |
| Competency ID and date | |
| Activity, variant ID and conditions | |
| Evidence reference | |
| Observations | |
| Learner time used | |
| Assessor time used | |
| Outcome | Competent / Not Yet Competent / Insufficient Evidence |
| Evidence supporting the outcome | |
| Feedback | |
| Reassessment reference | |

## Status

**Approved**

- The Week 6 allocation of 600 minutes.
- The timing pilot protocol.
- The competency pass conditions and project acceptance tests.

**Planned:** Private, equivalent modification and reassessment variants, held outside this repository.

**Unresolved:** Execute the assessment pilot and validate whether the approved Week 6 allocation supports reliable competency decisions. The pilot does not change competency pass conditions.
