# Foundation Assessment Specification

Defines how the [Foundation Pathway](index.md) competencies and projects are assessed. Conditions, Week 6 allocation, remediation and progression are set there.

## Decision rules

Decide each competency separately.

| Outcome | Rule |
| --- | --- |
| Competent | The pass condition is met independently, explained and verified, with attributable evidence |
| Not Yet Competent | A fail condition occurs, or the pass condition is not met |
| Insufficient Evidence | The assessor cannot observe or attribute enough to decide |

Permitted documentation lookup is not a failure. The learner may correct mistakes within the allotted time.

## Programming

| ID | Pass when learner | Evidence | Fails if |
| --- | --- | --- | --- |
| PRG-01 | Lists inputs, outputs, constraints and steps for an unseen problem | Written breakdown | A required input, output or constraint is missed |
| PRG-02 | Writes finite, ordered steps and traces them on given cases | Pseudocode and trace | Any case gives a wrong result or never ends |
| PRG-03 | Chooses types that hold the required values and explains them | Code and explanation | Required data is lost or truncated |
| PRG-04 | Uses conditions and loops that cover all required cases | Code and test run | A required branch or loop boundary is wrong |
| PRG-05 | Splits work into suitable functions with clear parameters and results | Code and explanation | Distinct tasks are not separated, or results are wrong |
| PRG-06 | Reads, validates and prints data as required | Test run | Invalid input is accepted, crashes or loops |
| PRG-07 | Reproduces, locates, explains and fixes a seeded defect | Debugging record | Cause is unexplained or defect remains |
| PRG-08 | Executes normal, boundary and invalid test cases, compares actual results with expected results, and records discrepancies | Test table | A category is missing or results are not checked |

## C++

| ID | Pass when learner | Evidence | Fails if |
| --- | --- | --- | --- |
| CPP-01 | Writes code that builds as C++20 with Clang | Source and build output | Code does not build |
| CPP-02 | Organises headers, sources and entry point, and explains each | Project tree | Learner cannot say where a change belongs |
| CPP-03 | Defines and calls functions with parameters and return values | Code and test run | A signature or return is wrong |
| CPP-04 | Modifies a caller's object by reference and uses `const&` for reading | Code and explanation | Cannot explain reference versus copy |
| CPP-05 | Stores and processes data with `std::string` and `std::vector` | Code and test run | Out-of-range access or wrong contents |
| CPP-06 | Defines a class with data, constructor and member functions | Code and demonstration | Class is unused or does not work |
| CPP-07 | Predicts when a local object is constructed and destroyed | Demonstration | Prediction is wrong or unexplained |
| CPP-08 | Uses `std::ofstream` in a limited scope and explains open and close | Code and explanation | Open failure is unchecked or release is misexplained |
| CPP-09 | Builds a multi-file program and explains compiling versus linking | Commands and output | Build fails or stages are confused |

## Linux

| ID | Pass when learner | Evidence | Fails if |
| --- | --- | --- | --- |
| LNX-01 | Navigates, finds, creates and copies to a given structure | Observed session | Result differs from the required structure |
| LNX-02 | Runs commands with options and quoted arguments | Observed session | Arguments are passed incorrectly |
| LNX-03 | Inspects, sets and verifies requested permissions | Before and after listing | Permissions are wrong or broader than requested |
| LNX-04 | Finds a named process, gives its PID and explains its state | Observed session | Wrong process or cannot explain output |
| LNX-05 | Clones, changes, commits and inspects history | Repository log | Change is uncommitted or history unexplained |
| LNX-06 | Compiles and runs a C++20 program with Clang | Commands and output | No working executable |
| LNX-07 | Explains a diagnostic, fixes its cause and rebuilds cleanly | Diagnostic, fix, rebuild | Cause is unexplained, or the diagnostic is only hidden or suppressed |
| LNX-08 | Writes a CMake configuration and builds with Ninja | `CMakeLists.txt` and output | A clean build fails |
| LNX-09 | Runs tests and explains a failure | Test output | Failure is missed or misread |
| LNX-10 | Uses an appropriate debugger to pause, inspect relevant state and confirm a fix | Observed debugging session | Cannot inspect the state or verify the fix |
| LNX-11 | Finds authoritative documentation and applies it | Reference and result | Source is missing or misapplied |

## Project acceptance tests

Each program must build cleanly with CMake, Ninja and Clang. Invalid input must produce a message and let the user continue.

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
| No entries | Shows “no entries”; no statistics |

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
| No records | Shows “no entries” |

Duplicates are never merged or discarded. Each counts toward the total and the 20-record limit.

## Evidence record

| Field | Entry |
| --- | --- |
| Learner and assessor | |
| Competency ID and date | |
| Activity and conditions | |
| Evidence reference | |
| Observations | |
| Outcome | Competent / Not Yet Competent / Insufficient Evidence |
| Evidence supporting the outcome | |
| Feedback | |
| Reassessment reference | |

## Status

**Planned:** private, equivalent modification and reassessment variants, held outside this repository.

**Unresolved**

- Pilot the pass conditions and Week 6 timing.
- Choose the standard assessment debugger and approved alternatives.
