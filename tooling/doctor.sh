#!/usr/bin/env bash
#
# Wireframe laboratory diagnostics
#
# Validates the version manifest and checks available laboratory tools
# against their pinned versions. It does not install, download, upgrade
# or configure software, modify repository files, or change BASELINE_STATUS.
#
# Supported platform: Linux x86-64. Requires Bash 4.0+.

if [ -z "${BASH_VERSION:-}" ] || (( BASH_VERSINFO[0] < 4 )); then
    printf 'Error: Bash 4.0 or newer is required.\n' >&2
    exit 3
fi

set -euo pipefail
export LC_ALL=C
unset CDPATH
umask 022

readonly EXIT_FAILURE=1
readonly EXIT_USAGE=2
readonly EXIT_UNSUPPORTED=3

fail() {
    printf 'Error: %s\n' "$1" >&2
    exit "${2:-$EXIT_FAILURE}"
}

usage() {
    printf 'Usage: doctor.sh [-h|--help]\n\n'
    printf 'Validates the Wireframe version manifest and checks laboratory tools.\n'
    printf 'The diagnostic is read-only and never changes BASELINE_STATUS.\n'
}

# ---------------------------------------------------------------------------
# Arguments
# ---------------------------------------------------------------------------

if (( $# == 1 )) && [[ "$1" == "-h" || "$1" == "--help" ]]; then
    usage
    exit 0
fi

if (( $# != 0 )); then
    usage >&2
    fail "Invalid arguments." "$EXIT_USAGE"
fi

# ---------------------------------------------------------------------------
# Platform
# ---------------------------------------------------------------------------

[[ "$(uname -s)" == "Linux" ]] ||
    fail "Linux is required." "$EXIT_UNSUPPORTED"

[[ "$(uname -m)" == "x86_64" ]] ||
    fail "x86-64 is required." "$EXIT_UNSUPPORTED"

# ---------------------------------------------------------------------------
# Repository location
# ---------------------------------------------------------------------------

script_dir="${BASH_SOURCE[0]%/*}"
[[ "$script_dir" != "${BASH_SOURCE[0]}" ]] || script_dir="."

REPOSITORY_ROOT="$(
    cd -- "${script_dir}/.." &&
        pwd -P
)" || fail "Unable to resolve the repository root."

readonly REPOSITORY_ROOT
readonly TOOLING_DIR="${REPOSITORY_ROOT}/tooling"
readonly MANIFEST_FILE="${TOOLING_DIR}/versions.env"

# ---------------------------------------------------------------------------
# Repository files
# ---------------------------------------------------------------------------

[[ ! -L "$TOOLING_DIR" && -d "$TOOLING_DIR" ]] ||
    fail "tooling/ must be a real directory."

for path in \
    "${REPOSITORY_ROOT}/COURSE.md" \
    "${REPOSITORY_ROOT}/LABORATORY.md" \
    "$MANIFEST_FILE"; do

    [[ ! -L "$path" ]] ||
        fail "Must not be a symbolic link: $path"

    [[ -f "$path" && -r "$path" ]] ||
        fail "Missing or unreadable file: $path"
done

# ---------------------------------------------------------------------------
# Manifest schema
# ---------------------------------------------------------------------------

readonly ENTRY_PATTERN='^[[:space:]]*([A-Z][A-Z0-9_]*)[[:space:]]*=[[:space:]]*([A-Za-z0-9][A-Za-z0-9._+-]*)[[:space:]]*$'
readonly VERSION_PATTERN='^[0-9]+(\.[0-9]+)+[a-z]?([+-][0-9A-Za-z.]+)?$'

readonly VERSION_KEYS=(
    CLANG_VERSION
    GCC_VERSION
    BINUTILS_VERSION
    MAKE_VERSION
    CMAKE_VERSION
    MESON_VERSION
    NINJA_VERSION
    PYTHON_VERSION
    LLDB_VERSION
    GDB_VERSION
    RUST_VERSION
    ZIG_VERSION
    LIBURING_VERSION
    STRACE_VERSION
    VALGRIND_VERSION
    BPFTRACE_VERSION
    AFLPP_VERSION
    SHELLCHECK_VERSION
    VALE_VERSION
    MARKDOWNLINT_CLI2_VERSION
)

readonly REQUIRED_KEYS=(
    VERSIONS_CHECKED
    BASELINE_STATUS
    "${VERSION_KEYS[@]}"
)

declare -A manifest=()
declare -A allowed_keys=()

for key in "${REQUIRED_KEYS[@]}"; do
    allowed_keys["$key"]=1
done

# ---------------------------------------------------------------------------
# Calendar date validation
# ---------------------------------------------------------------------------

validate_date() {
    local year
    local month
    local day
    local max_day

    [[ "$1" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]] ||
        return 1

    year=$((10#${BASH_REMATCH[1]}))
    month=$((10#${BASH_REMATCH[2]}))
    day=$((10#${BASH_REMATCH[3]}))

    case "$month" in
        1|3|5|7|8|10|12)
            max_day=31
            ;;
        4|6|9|11)
            max_day=30
            ;;
        2)
            max_day=28

            if (( year % 400 == 0 || (year % 4 == 0 && year % 100 != 0) )); then
                max_day=29
            fi
            ;;
        *)
            return 1
            ;;
    esac

    (( year >= 1 && day >= 1 && day <= max_day ))
}

# ---------------------------------------------------------------------------
# Manifest parsing
# Parse the manifest as data. Never source it.
# ---------------------------------------------------------------------------

line_number=0

while IFS= read -r line || [[ -n "$line" ]]; do
    line_number=$((line_number + 1))

    [[ "$line" =~ ^[[:space:]]*(#.*)?$ ]] && continue

    [[ "$line" =~ $ENTRY_PATTERN ]] ||
        fail "Invalid manifest entry at line ${line_number}."

    key="${BASH_REMATCH[1]}"
    value="${BASH_REMATCH[2]}"

    [[ -n "${allowed_keys[$key]+present}" ]] ||
        fail "Unknown manifest key '${key}' at line ${line_number}."

    [[ -z "${manifest[$key]+present}" ]] ||
        fail "Duplicate manifest key '${key}' at line ${line_number}."

    manifest["$key"]="$value"
done < "$MANIFEST_FILE"

# ---------------------------------------------------------------------------
# Required entries
# ---------------------------------------------------------------------------

for key in "${REQUIRED_KEYS[@]}"; do
    [[ -n "${manifest[$key]+present}" ]] ||
        fail "Required manifest entry is missing: ${key}."
done

# ---------------------------------------------------------------------------
# Version validation
# ---------------------------------------------------------------------------

for key in "${VERSION_KEYS[@]}"; do
    [[ "${manifest[$key]}" =~ $VERSION_PATTERN ]] ||
        fail "Invalid version for ${key}: ${manifest[$key]}."
done

# ---------------------------------------------------------------------------
# Metadata validation
# ---------------------------------------------------------------------------

validate_date "${manifest[VERSIONS_CHECKED]}" ||
    fail "VERSIONS_CHECKED must be a valid YYYY-MM-DD date."

case "${manifest[BASELINE_STATUS]}" in
    UNTESTED|TESTED)
        ;;
    *)
        fail "BASELINE_STATUS must be UNTESTED or TESTED."
        ;;
esac

# ---------------------------------------------------------------------------
# Version matching
# Match a complete version token, not a substring of another version.
# ---------------------------------------------------------------------------

version_matches() {
    local text="$1"
    local pin="$2"
    local escaped_pin
    local pattern

    escaped_pin="${pin//./\\.}"
    escaped_pin="${escaped_pin//+/\\+}"

    pattern="(^|[^0-9.])${escaped_pin}($|[^0-9A-Za-z.+-])"

    [[ "$text" =~ $pattern ]]
}

# ---------------------------------------------------------------------------
# Diagnostic counters
# ---------------------------------------------------------------------------

required_checks=0
required_matches=0
required_problems=0
optional_checks=0
optional_problems=0
debugger_matches=0

# ---------------------------------------------------------------------------
# Tool checker
#
# Roles:
#   required  - Must exist, run successfully and match its pinned version.
#   debugger  - LLDB or GDB must match its pinned version.
#   optional  - Reported but does not fail the diagnostic.
# ---------------------------------------------------------------------------

check_tool() {
    local label="$1"
    local expected="$2"
    local role="$3"
    shift 3

    local command_name="$1"
    local output=""
    local status=0
    local first_line=""

    if [[ "$role" == "optional" ]]; then
        optional_checks=$((optional_checks + 1))
    else
        required_checks=$((required_checks + 1))
    fi

    if ! command -v "$command_name" >/dev/null 2>&1; then
        case "$role" in
            optional)
                optional_problems=$((optional_problems + 1))
                printf 'OPTIONAL  %-20s expected %s; command not found\n' \
                    "$label" "$expected"
                ;;
            *)
                required_problems=$((required_problems + 1))
                printf 'MISSING   %-20s expected %s; command not found\n' \
                    "$label" "$expected"
                ;;
        esac
        return
    fi

    if output="$("$@" 2>&1 </dev/null)"; then
        status=0
    else
        status=$?
    fi

    first_line="${output%%$'\n'*}"

    if (( status == 0 )) && version_matches "$output" "$expected"; then
        if [[ "$role" == "debugger" ]]; then
            debugger_matches=$((debugger_matches + 1))
        fi

        if [[ "$role" == "optional" ]]; then
            printf 'OPTIONAL  %-20s %s\n' "$label" "$expected"
        else
            required_matches=$((required_matches + 1))
            printf 'MATCH     %-20s %s\n' "$label" "$expected"
        fi
        return
    fi

    if [[ "$role" == "optional" ]]; then
        optional_problems=$((optional_problems + 1))

        if (( status != 0 )); then
            printf 'OPTIONAL  %-20s command exited with status %s\n' \
                "$label" "$status"
        else
            printf 'OPTIONAL  %-20s expected %s; received: %s\n' \
                "$label" "$expected" "${first_line:-no output}"
        fi
        return
    fi

    required_problems=$((required_problems + 1))

    if (( status != 0 )); then
        printf 'ERROR     %-20s command exited with status %s\n' \
            "$label" "$status"
    else
        printf 'MISMATCH  %-20s expected %s; received: %s\n' \
            "$label" "$expected" "${first_line:-no output}"
    fi
}

# ---------------------------------------------------------------------------
# Required tool checks
# ---------------------------------------------------------------------------

printf 'Wireframe laboratory diagnostics\n'
printf 'Repository: %s\n' "$REPOSITORY_ROOT"
printf 'Manifest date: %s\n' "${manifest[VERSIONS_CHECKED]}"
printf 'Baseline status: %s\n\n' "${manifest[BASELINE_STATUS]}"

printf 'Required tools\n'

check_tool "Clang" \
    "${manifest[CLANG_VERSION]}" required \
    clang --version

check_tool "GCC" \
    "${manifest[GCC_VERSION]}" required \
    gcc --version

check_tool "GNU Binutils" \
    "${manifest[BINUTILS_VERSION]}" required \
    ld --version

check_tool "GNU Make" \
    "${manifest[MAKE_VERSION]}" required \
    make --version

check_tool "CMake" \
    "${manifest[CMAKE_VERSION]}" required \
    cmake --version

check_tool "Meson" \
    "${manifest[MESON_VERSION]}" required \
    meson --version

check_tool "Ninja" \
    "${manifest[NINJA_VERSION]}" required \
    ninja --version

check_tool "Python" \
    "${manifest[PYTHON_VERSION]}" required \
    python3 --version

check_tool "Rust" \
    "${manifest[RUST_VERSION]}" required \
    rustc --version

check_tool "Zig" \
    "${manifest[ZIG_VERSION]}" required \
    zig version

check_tool "liburing" \
    "${manifest[LIBURING_VERSION]}" required \
    pkg-config --modversion liburing

check_tool "strace" \
    "${manifest[STRACE_VERSION]}" required \
    strace --version

check_tool "Valgrind" \
    "${manifest[VALGRIND_VERSION]}" required \
    valgrind --version

check_tool "bpftrace" \
    "${manifest[BPFTRACE_VERSION]}" required \
    bpftrace --version

check_tool "ShellCheck" \
    "${manifest[SHELLCHECK_VERSION]}" required \
    shellcheck --version

check_tool "Vale" \
    "${manifest[VALE_VERSION]}" required \
    vale --version

check_tool "markdownlint-cli2" \
    "${manifest[MARKDOWNLINT_CLI2_VERSION]}" required \
    markdownlint-cli2 --version

# ---------------------------------------------------------------------------
# Debugger alternatives
# At least one debugger must match its pinned version.
# ---------------------------------------------------------------------------

printf '\nDebugger alternatives\n'

check_tool "LLDB" \
    "${manifest[LLDB_VERSION]}" debugger \
    lldb --version

check_tool "GDB" \
    "${manifest[GDB_VERSION]}" debugger \
    gdb --version

if (( debugger_matches == 0 )); then
    required_problems=$((required_problems + 1))
    printf 'ERROR     %-20s neither LLDB nor GDB matched its pinned version\n' \
        "Debugger"
else
    printf 'MATCH     %-20s %s accepted\n' \
        "Debugger" "LLDB or GDB"
fi

# ---------------------------------------------------------------------------
# Optional tools
# ---------------------------------------------------------------------------

printf '\nOptional tools\n'

check_tool "AFL++" \
    "${manifest[AFLPP_VERSION]}" optional \
    afl-fuzz --version

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------

printf '\nDiagnostic summary\n'
printf 'Required checks:   %s\n' "$required_checks"
printf 'Required matches:  %s\n' "$required_matches"
printf 'Required problems: %s\n' "$required_problems"
printf 'Optional checks:   %s\n' "$optional_checks"
printf 'Optional problems: %s\n' "$optional_problems"
printf 'Baseline status:   %s\n' "${manifest[BASELINE_STATUS]}"

if (( required_problems > 0 )); then
    printf '\nDiagnostic failed. Resolve the required tool problems.\n'
    printf 'BASELINE_STATUS remains unchanged.\n'
    exit "$EXIT_FAILURE"
fi

printf '\nAll required version checks passed.\n'
printf 'This diagnostic does not establish laboratory acceptance.\n'
printf 'BASELINE_STATUS remains unchanged.\n'
exit 0
