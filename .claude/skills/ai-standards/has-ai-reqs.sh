#!/bin/bash
# Exit 0 if an approved PRD in this project has a REQ classified as AI, else 1.
# Run from the project root. Used by the CI workflow's eval job.
for f in docs/02-product/PRD-v*.md docs/00-onboarding/As-Built-PRD-v*.md; do
    [ -f "$f" ] || continue
    head -20 "$f" | grep -qE '^status:[[:space:]]*Approved' || continue
    if grep -qE '^- \*\*AI:\*\* Yes' "$f"; then
        echo "AI requirements found in $f"
        exit 0
    fi
done
echo "No approved AI requirements"
exit 1
