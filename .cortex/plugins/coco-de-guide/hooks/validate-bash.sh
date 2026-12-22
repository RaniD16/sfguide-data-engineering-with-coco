#!/bin/bash
# PreToolUse hook: block dbt commands that target prod.
INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if echo "$CMD" | grep -Eq '(^|[^[:alnum:]_-])dbt([[:space:]]|$)' \
  && echo "$CMD" | grep -Eq -- '(--target|-t)(=|[[:space:]]+)prod([[:space:]]|$|[;&|"'"'"'])'; then
  echo "Blocked: direct production dbt runs (--target prod) are not allowed. Use the CI/CD pipeline to deploy to prod instead." >&2
  exit 2
fi

exit 0
