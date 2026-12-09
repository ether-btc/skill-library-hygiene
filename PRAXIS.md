# PRAXIS — Skill Library Hygiene

## Problem classification

This is a staged **AUDIT → HARDEN → VERIFY → CONTRIBUTE** project. The target is a Hermes skill that audits local skill libraries; the project must prove both its own helper safety and its installation contract before upstream contribution.

## Goal

Produce a reproducible, profile-aware, fail-closed skill-library audit tool with safe reference validation, validated curator telemetry, and reversible lifecycle guidance.

## Scope

- `skills/skill-library-hygiene/`
- `tests/`
- package/install documentation and verification artifacts
- local-only upstream contribution preparation

Out of scope: automatic archive/delete behavior, live profile restructuring, upstream push/merge, and unrelated Hermes or PromPro work.

## Invariants

- No automatic deletion, archive, or profile mutation.
- Explicit profile selection must select matching curator telemetry.
- Traversal and symlink escapes fail closed.
- Malformed manifests and invalid telemetry fail closed.
- Original upstream content remains attributable through the pinned base commit.

## Gates

1. **Provenance:** pin upstream base and preserve the local diff.
2. **Threat model:** inspect filesystem, telemetry, parser, and subprocess boundaries.
3. **Behavior:** regression tests cover each hardened invariant.
4. **Package:** clean checkout/install layout and pointer checks pass.
5. **Independent review:** Codex reviews the final tree and every finding is dispositioned.
6. **Contribution:** local commit/PR candidate only; pushing requires separate approval.

## Definition of done

A local contribution candidate is ready when gates 1–5 have reproducible receipts, the verifier passes from the durable checkout, and no unresolved HIGH/MEDIUM finding remains. Upstream acceptance and active-profile installation are separate states.
