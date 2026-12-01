# System Architecture

**Status:** Foundation draft
**Date:** December 2026

## 1. Architecture decision

The initial product will use a modular monolith.

The trusted learning platform will be one deployable Next.js application. Internal modules will have explicit responsibilities and boundaries. Lab orchestration will not be part of the MVP.

This avoids premature microservices while preserving the option to extract independently deployable services when justified by measured requirements.

## 2. Proposed technology direction

| Area | Proposed technology | Decision status |
|---|---|---|
| Web application | Next.js App Router | Recommended |
| Language | TypeScript | Recommended |
| UI | Tailwind CSS and accessible components | Recommended |
| Workspace | pnpm workspaces | Recommended |
| Database | Supabase PostgreSQL | Approved |
| ORM | Drizzle ORM | Approved |
| Authentication | Supabase Auth | Approved |
| Database hosting | Separate Sahel Cyber Labs Supabase project | Approved |
| Content | MDX | Recommended |
| Validation | Zod | Recommended |
| Unit/integration tests | Vitest | Recommended |
| Browser tests | Playwright | Recommended |
| CI | GitHub Actions | Recommended |

Versions must be selected and pinned during implementation after compatibility checks. Do not assume that a major version is supported by every dependency.

## 3. Logical architecture

### Presentation layer

Responsible for:
- Public pages.
- Authentication screens.
- Learner dashboard.
- Learning paths and lessons.
- Challenge catalogue and submission interface.
- Administrative interfaces.

Presentation components must not contain authoritative scoring or authorization logic.

### Application layer

Responsible for:
- Authentication integration.
- Authorization and permission checks.
- Learning progress operations.
- Challenge submission workflows.
- Scoring and leaderboard queries.
- Administrative use cases.
- Audit event creation.

Sensitive operations must execute on the server.

### Domain layer

Responsible for:
- Learner and organization rules.
- Enrollment and progress rules.
- Challenge lifecycle and verification rules.
- Points ledger rules.
- Role and permission definitions.

Domain logic should be testable without rendering React components.

### Data layer

Responsible for:
- PostgreSQL access.
- Drizzle schema and migrations.
- Transaction boundaries.
- Query implementation.
- Database constraints and indexes.

Database access should be centralized in server-only modules.

## 4. Initial repository structure

```text
sahel-cyber-labs/
├── apps/
│   └── web/
├── packages/
│   ├── database/
│   ├── auth/
│   ├── validation/
│   └── config/
├── content/
│   ├── paths/
│   ├── lessons/
│   ├── challenges/
│   └── writeups/
├── docs/
│   ├── architecture/
│   ├── security/
│   └── contributing/
├── tests/
├── .github/
│   └── workflows/
├── pnpm-workspace.yaml
├── package.json
└── README.md
```

Create packages only when they establish a genuine boundary or are shared by multiple parts of the application. Do not create empty abstractions just to fill this structure.

## 5. Trust boundaries

### Zone 1: Trusted platform

Contains authentication integration, application logic, database access, content management, scoring, and administration.

### Zone 2: Future lab control plane

A separately controlled service responsible for requesting, provisioning, monitoring, and terminating isolated lab environments.

It must not execute learner code itself and must not have unrestricted access to the production database.

### Zone 3: Untrusted lab environments

Future environments in which learners may obtain administrator or root privileges. They must be treated as hostile.

No learner-controlled workloads are permitted in the MVP.

## 6. Important application boundaries

- Client components must never receive secrets.
- Server-only modules must not be imported into client bundles.
- All sensitive mutations require server-side authentication and authorization.
- Client-provided user IDs, roles, scores, and organization IDs are untrusted.
- Database transactions must protect operations that update progress and award points.
- Public content and private answer material must have separate access paths.
- Administrative operations must be audited.

## 7. Content architecture

Lessons and learning path metadata should be version-controlled.

Content must have:
- Stable identifiers or slugs.
- Learning objectives.
- Prerequisites where appropriate.
- Content review status.
- Attribution and licensing information where applicable.
- A defined publication process.

Official challenge write-ups must not expose answers to learners before the intended release condition.

## 8. Future lab architecture

When approved, lab infrastructure should be separate from the trusted application.

Expected lifecycle:

1. Learner requests an authorized lab.
2. Application checks enrollment, eligibility, and quotas.
3. A trusted control plane receives a restricted provisioning request.
4. An isolated worker provisions the environment.
5. A restricted gateway provides learner access.
6. Session expiration triggers termination and cleanup.
7. Events are recorded for audit and incident response.

Production lab isolation requires a dedicated threat model, network design, resource limits, termination controls, and independent security review.

## 9. Architecture decision records

Significant decisions must be documented under `docs/architecture/decisions/`.

Each record should include:
- Context.
- Decision.
- Alternatives considered.
- Security and operational consequences.
- Date and status.

## 10. Current unresolved decisions

- Exact dependency versions, subject to compatibility verification.
- Deployment provider and commercial-use requirements.
- Content contribution and review policy.
- Account deletion and retention policy.
- Future localization and institutional features.

## 11. Learning progression architecture

Learning progression is a domain capability and must be enforced by the application server.

The logical workflow is:

```text
Learning Path
    |
    v
Module
    |
    v
Required Lessons
    |
    v
Knowledge Assessment
    |
    v
Prerequisite Evaluation
    |
    v
Practical Exercise
    |
    v
Mastery Assessment
    |
    v
Next Module
```

The application must distinguish:

- Lesson completion.
- Knowledge assessment attempts and results.
- Practical exercise attempts and completion.
- Mastery assessment attempts and results.
- Module progression and eligibility.

The server must evaluate prerequisites from trusted database records. Client-side progress indicators are presentation only and must never grant access.

Learning content should define prerequisite relationships explicitly. Avoid hardcoding curriculum progression into individual page components.

## 12. Progression service boundary

A dedicated server-side progression domain module should own:

- Eligibility evaluation.
- Prerequisite resolution.
- Assessment completion recording.
- Exercise unlocking.
- Module progression.
- Progress summaries.

Challenge verification and progression must work together without allowing the browser to award completion or points.


## 13. Approved progression policy

The progression service must implement the approved decisions in `DATABASE_DESIGN.md` Section 8 and `DESIGN_DECISIONS.md`.

The service must:

- Evaluate all configured prerequisites, not just one prerequisite.
- Require all lesson and knowledge-assessment prerequisites before practical access.
- Require practical completion before the associated mastery assessment.
- Require both practical completion and a passed mastery assessment before awarding module mastery.
- Apply the configured assessment passing threshold, using 80% as the default for knowledge checks.
- Record every assessment attempt.
- Reject invalid or cyclic prerequisite relationships.
- Award challenge points only once per learner per challenge.
- Record points corrections through compensating entries and audit events.

These rules must be enforced in server-side application services and supported by database constraints. Client-side UI state is never authoritative.
