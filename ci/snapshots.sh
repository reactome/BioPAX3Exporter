#!/usr/bin/env bash
# No snapshot dependencies: the build resolves releases only (spec 001 T010).
#
# graph-core was 3.0.0-SNAPSHOT, a moving target that this script pinned by checksum.
# It is now a release from Maven Central, under reactome-parent 1.0.8, and
# nothing else this build uses is a snapshot. A snapshot coming back would make the
# build depend again on what a repository serves today, so "check" refuses any.
# This project's own modules are a snapshot between releases, but they are built in the same
# reactor, so they never reach the local repository the check reads.
#
#   ci/snapshots.sh list    print the snapshot jars and poms resolved, with their sha1
#   ci/snapshots.sh check   fail if there are any
#
set -euo pipefail

repo="${MAVEN_LOCAL_REPO:-$HOME/.m2/repository}"

list() {
    # In a process substitution a failure is not seen by set -e: fail loudly instead.
    [ -d "$repo" ] || { echo "no local repository at $repo" >&2; return 1; }
    (cd "$repo" &&
        find . -type f \( -name '*-SNAPSHOT.jar' -o -name '*-SNAPSHOT.pom' \) |
        sed 's|^\./||' | LC_ALL=C sort | xargs -r sha1sum)
}

case "${1:-}" in
    list) list ;;
    check)
        found=$(list)
        if [ -n "$found" ]; then
            printf '%s\n' "$found" >&2
            echo "The build resolved snapshot dependencies (above). Depend on releases only." >&2
            exit 1
        fi
        echo "No snapshot dependencies."
        ;;
    *) echo "usage: $0 list|check" >&2; exit 2 ;;
esac
