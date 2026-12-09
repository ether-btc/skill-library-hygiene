# Roadmap — Skill Library Hygiene

## M1 — Durable baseline
**State:** complete.

Done when the hardened patch exists outside `/tmp`, retains the pinned upstream base, and its implementation hash matches the preserved checkout.

## M2 — Independent safety review
**State:** next; riskiest gate.

Review parser termination, profile/telemetry identity, numeric telemetry validation, duplicate names, symlink containment, cross-skill identity, subprocess environment, and error handling. Done when Codex reviews the final tree and each finding is reproduced or rejected with evidence.

## M3 — Package and install contract

Validate clean installation, local profile discovery, pointer integrity, and standard-library-only runtime assumptions in a temporary profile. Done when the clean-install smoke test passes without changing the active profile.

## M4 — Local contribution candidate

Create a focused local branch/commit containing only confirmed fixes and tests. Done when the verifier passes on the committed tree and issue links are attached in the decision record. Do not push without approval.

## M5 — Upstream disposition and adoption

Compare maintainer changes with the local patch, then re-verify any adopted version. Done when source, installed copy, and upstream disposition are recorded separately.
