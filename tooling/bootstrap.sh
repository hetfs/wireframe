#!/usr/bin/env bash
#
# Wireframe bootstrap
#
# Validates the repository structure and version manifest, then creates
# the required laboratory directories. It does not install, download,
# upgrade or configure software, or change BASELINE_STATUS.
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
    printf 'Usage: bootstrap.sh [-h|--help]\n\n'
    printf 'Validates the Wireframe repository and creates its lab directories.\n'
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
# Directory initialization
# Parents must appear before their children.
# ---------------------------------------------------------------------------

readonly REQUIRED_DIRECTORIES=(
    labs
    tests
    tests/tooling
    tests/infrastructure
)

for directory in "${REQUIRED_DIRECTORIES[@]}"; do
    path="${REPOSITORY_ROOT}/${directory}"

    [[ ! -L "$path" ]] ||
        fail "Symbolic link not allowed: $path"

    if [[ ! -d "$path" ]]; then
        [[ ! -e "$path" ]] ||
            fail "Expected a directory: $path"

        mkdir -- "$path" ||
            fail "Unable to create directory: $path"
    fi
done

# ---------------------------------------------------------------------------
# Completion
# ---------------------------------------------------------------------------

printf 'Wireframe bootstrap completed successfully.\n'
printf 'Repository: %s\n' "$REPOSITORY_ROOT"
printf 'Manifest date: %s\n' "${manifest[VERSIONS_CHECKED]}"
printf 'Baseline status: %s\n' "${manifest[BASELINE_STATUS]}"
printf 'Validated version pins: %s\n' "${#VERSION_KEYS[@]}"
printf 'Directories ready: %s\n' "${REQUIRED_DIRECTORIES[*]}"
printf 'No software was installed and no existing files were changed.\n'
