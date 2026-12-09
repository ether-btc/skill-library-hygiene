# Status — Skill Library Hygiene

**As of:** 2026-09-01  
**State:** Upstream maintainer landed equivalent fixes; duplicate PR #6 was closed as superseded.  
**Active checkout:** `/home/hermes-pi/projects/skill-library-hygiene`  
**Pinned base:** `27178b34d6cca77b22f55e40537da5c5a88cb2ac`

## Verified facts

- Hardened files: `audit_library.py`, `verify_ptrs.py`, and their two test modules.
- Local regression suite: `/home/hermes-pi/projects/skill-library-hygiene/scripts/verify.sh` → `Ran 39 tests`, `OK`; Ruff, Bandit, bytecode compilation, pointer checks, and diff checks passed. Full receipt: `/tmp/skill-library-hygiene-final-verify-10.log`.
- Five upstream issues were filed on `gryknight9/skill-library-hygiene` (#1–#5).
- Hardened skill is installed in the default Hermes profile separately from this source checkout.
- Clean temporary-profile audit and pointer smoke test passed; the active profile was not changed.
- Solar Pro 4 review: `GO-WITH-CONDITIONS`; raw receipt `/tmp/skill-library-hygiene-solar-response.json`, extracted review `/tmp/skill-library-hygiene-solar-review.txt`. Its medium symlink-directory concern is not reproducible against `skill_files()` path containment; its test-count concern is contradicted by 8 + 14 = 22 test methods. Remaining low observations are non-blocking and not adopted.
- Codex final gate: `CONDITIONAL`; all reported conditions were reproduced and addressed or rejected with evidence. Latest receipt: `/tmp/skill-library-hygiene-codex-final-gate-8.out`.
- Local upstream candidate: commit `9dad4bd5723527062cc0f1fbbf6e1708e8ffd546`; final diff receipt `/tmp/skill-library-hygiene-upstream-candidate-final.patch`, SHA-256 `282d9eaedd95894bc33b7ce380f53ded4389837f46518cde7f9c5b601ce7128b`.
- Upstream PR: [#6](https://github.com/gryknight9/skill-library-hygiene/pull/6), from `ether-btc/skill-library-hygiene`; closed as superseded after the maintainer landed equivalent fixes.
- No merge, automatic profile lifecycle operation, or live Hermes update occurred.

## Open gates

- Upstream implementation is the source of truth; review the maintainer commits before any controlled adoption. Do not update the active profile without a separate decision.

## Next action

The next operator should treat upstream `main` as authoritative and re-run `scripts/verify.sh` after any local change. No active-profile mutation has occurred.

The governance files in this checkout are local review evidence; the upstream candidate is limited to the confirmed implementation and regression-test changes. Upstream issue references: [#1](https://github.com/gryknight9/skill-library-hygiene/issues/1), [#2](https://github.com/gryknight9/skill-library-hygiene/issues/2), [#3](https://github.com/gryknight9/skill-library-hygiene/issues/3), [#4](https://github.com/gryknight9/skill-library-hygiene/issues/4), [#5](https://github.com/gryknight9/skill-library-hygiene/issues/5).
