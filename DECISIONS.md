# Decisions — Skill Library Hygiene

## ADR-001 — Preserve the pinned upstream boundary

**Date:** 2026-09-01  
**Decision:** Keep the local hardening patch based on upstream commit `27178b34d6cca77b22f55e40537da5c5a88cb2ac`; do not rewrite history or push automatically.  
**Reason:** Reproducibility and user control are more important than contribution speed.  
**Alternatives rejected:** Editing the live installed copy directly; rebasing onto moving upstream without a new audit.  
**Revisit:** Before creating a contribution branch or after upstream maintainer changes.

## ADR-002 — Keep lifecycle changes advisory

**Date:** 2026-09-01  
**Decision:** The project may report candidates and provide curator commands, but must not archive, delete, or restructure active profiles automatically.  
**Reason:** Low usage is not proof of dispensability and lifecycle operations affect user state.  
**Revisit:** Only with an explicit user-approved lifecycle workflow and rollback receipt.

## ADR-003 — Treat divergent malformed copies as evidence

**Date:** 2026-09-01  
**Decision:** A malformed duplicate skill is preserved outside the live tree and is not merged into a valid canonical copy without provenance.  
**Reason:** Content divergence can be semantic, not merely formatting.  
**Revisit:** If authoritative source material is recovered.

## ADR-004 — Separate local control evidence from upstream payload

**Date:** 2026-09-01  
**Decision:** Keep PRAXIS/status/verifier artifacts local to this continuation project; prepare any upstream candidate from implementation and regression-test changes only.  
**Reason:** The control plane records local execution evidence and should not be represented as an upstream product requirement without maintainer agreement.  
**Related issues:** [#1](https://github.com/gryknight9/skill-library-hygiene/issues/1), [#2](https://github.com/gryknight9/skill-library-hygiene/issues/2), [#3](https://github.com/gryknight9/skill-library-hygiene/issues/3), [#4](https://github.com/gryknight9/skill-library-hygiene/issues/4), [#5](https://github.com/gryknight9/skill-library-hygiene/issues/5).  
**Revisit:** If the maintainer requests repository-level control artifacts.
