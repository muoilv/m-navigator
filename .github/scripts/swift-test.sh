#!/usr/bin/env bash
# Run `swift test` for one package; on failure, surface the failing lines as workflow annotations
# (visible on the run page and readable without downloading logs) and in the job summary.
set -uo pipefail
pkg="$1"
log="$(mktemp)"
swift --version
swift test --package-path "$pkg" 2>&1 | tee "$log"
status=${PIPESTATUS[0]}
if [ "$status" -ne 0 ]; then
  {
    echo "### ❌ swift test $pkg"
    echo '```'
    grep -E "error:|failed|XCTAssert|Fatal|fatalError|Test Case .* failed|✘" "$log" | head -60
    echo '```'
  } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"
  grep -E "error:|failed|XCTAssert|Fatal|✘" "$log" | head -30 | while IFS= read -r line; do
    echo "::error title=swift test $pkg::${line//%/%25}"
  done
fi
exit "$status"
