# Sahel Cyber Labs - Architecture Decision Record

**Status:** Approved MVP decisions
**Date:** December 2026
**Scope:** Initial platform architecture and MVP

This document records approved decisions. It is the single reference for the MVP choices listed below. Detailed implementation requirements remain in the product, architecture, database, and threat-model documents.

## ADR-001: Authentication provider

**Decision:** Use Supabase Auth.

- Validate identity and sessions server-side.
- Reference the Supabase authentication identity from the application profile.
- Do not create a second password store.
- Use a separate Supabase project for Sahel Cyber Labs.

## ADR-002: Database provider

**Decision:** Use Supabase PostgreSQL in the separate Sahel Cyber Labs project.

- Use PostgreSQL constraints for referential and data integrity.
- Use Drizzle ORM for application schema and reviewed migrations.
- Review generated SQL before applying migrations.
- Do not reuse another product's database or credentials.

## ADR-003: Enrollment model

**Decision:** Learners enroll in learning paths only for the MVP.

- Course-level enrollment is excluded.
- Prevent duplicate enrollment records for the same learner and path.

## ADR-004: Learning-first progression

**Decision:** Required study and knowledge assessment precede practical access.

The progression model is:

1. Complete required lessons.
2. Pass the associated knowledge assessment.
3. Unlock the practical exercise.
4. Complete the required practical exercise.
5. Pass the mastery assessment.
6. Earn module mastery and become eligible for the next module.

All configured prerequisites must be satisfied.

## ADR-005: Knowledge assessment threshold and attempts

**Decision:**

- Default knowledge-check passing threshold: 80%.
- Configure mastery-assessment passing thresholds explicitly; the knowledge-check default does not automatically apply.
- The threshold is configurable per assessment.
- Multiple attempts are permitted.
- Every attempt is recorded.
- The server calculates the score and pass result.
- A browser cannot submit an authoritative score or pass status.

## ADR-006: Module mastery

**Decision:** Both practical completion and a passed mastery assessment are required.

- A knowledge-check pass alone is insufficient.
- Practical completion alone is insufficient.
- The progression service records mastery only after both requirements are satisfied.

## ADR-007: Challenge scoring

**Decision:** Award challenge points once per learner per challenge.

- Repeated submissions cannot create duplicate awards.
- Enforce a UNIQUE `(user_id, challenge_id)` constraint in a dedicated challenge-award record.
- Create the award record and points ledger entry in one transaction.
- Preserve appropriate submission history without duplicating points.

## ADR-008: Points corrections

**Decision:** Use compensating ledger entries.

- Ordinary application roles cannot edit or delete historical ledger entries.
- Authorized administrators may create corrections.
- Each correction has a reason and reference to the original entry.
- Every correction is audited.

## ADR-009: Content ownership

**Decision:** Learning content is global in the MVP.

- Private organization-owned content is excluded.
- Institutional content permissions and assignments are deferred.

## ADR-010: Prerequisite model

**Decision:**

- Support lesson completion and assessment passage as practical-exercise prerequisites.
- Support practical completion as a prerequisite for mastery assessment and module progression.
- Allow multiple prerequisites for a target.
- All required prerequisites must be satisfied.
- Reject cycles and self-dependencies.
- Reject invalid, unpublished, or unavailable prerequisite references where they would incorrectly unlock content.
- Enforce eligibility on the server.

## ADR-011: Application architecture

**Decision:** Start with a modular monolith.

- Next.js App Router and TypeScript.
- pnpm workspaces.
- PostgreSQL and Drizzle.
- Keep trusted platform services separate from any future untrusted lab execution infrastructure.
- Do not introduce microservices or learner-controlled code execution in the MVP.

## Deferred decisions

The following remain outside the approved MVP decisions and require separate review:

- Account deletion and detailed retention schedules.
- Public contribution policy.
- Future pricing and institutional plans.
- French and Arabic localization.
- Isolated learner lab infrastructure.
- Certificate issuance and verification.
- Course-level enrollment.
- Organization-owned private learning content.

## Change control

Changes to these approved decisions must be documented and reviewed before implementation. Update this record and all affected product, architecture, database, and security documents together.
