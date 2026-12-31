#!/usr/bin/env bash
set -euo pipefail

msg_file="${1:-}"
if [ -z "$msg_file" ] || [ ! -f "$msg_file" ]; then
  echo "ERROR: commit message file not provided."
  exit 1
fi

first_line=$(head -n 1 "$msg_file")

# Allow Git-generated merge and revert commits
if [[ "$first_line" =~ ^(Merge |Revert ) ]]; then
  exit 0
fi

pattern='^\[#[0-9]+\] \| (feat|fix|chore|docs|refactor|test|ci|perf|build|style) \| [[:alnum:]].*$'
if ! [[ "$first_line" =~ $pattern ]]; then
  echo "ERROR: Invalid commit message:"
  echo "  $first_line"
  echo "Expected: [#<issue-number>] | <type> | <imperative summary>"
  echo "Example:  [#123] | feat | add OAuth token refresh"
  exit 1
fi