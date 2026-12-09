#!/usr/bin/env bash
set -euo pipefail
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"
for f in README.md PRAXIS.md ROADMAP.md DECISIONS.md STATUS.md skills/skill-library-hygiene/SKILL.md skills/skill-library-hygiene/scripts/audit_library.py skills/skill-library-hygiene/scripts/verify_ptrs.py; do
  test -s "$f"
done
python3 -B -m unittest discover -s tests -q
python3 -B -m py_compile skills/skill-library-hygiene/scripts/*.py tests/*.py
python3 skills/skill-library-hygiene/scripts/verify_ptrs.py skills/skill-library-hygiene
ruff check skills/skill-library-hygiene/scripts tests
bandit -q -r skills/skill-library-hygiene/scripts -ll
git diff --check
printf 'VERIFY: PASS\n'
