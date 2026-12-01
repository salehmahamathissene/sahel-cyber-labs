# Development Plan

**Status:** Initial roadmap
**Date:** December 2026

## 1. Delivery approach

Build incrementally as a modular monolith. Every milestone must have demonstrable acceptance criteria.

Do not begin lab orchestration, payment processing, or institutional portals before the core learning experience and security controls are working.

## 2. Milestone 0: Foundation and decisions

Tasks:
- Review product requirements.
- Review system architecture.
- Review threat model.
- Review database design.
- Confirm authentication and database providers.
- Confirm package manager and workspace structure.
- Define contribution and review policy.

Acceptance:
- Architecture decisions are documented.
- Open questions have owners and decisions.
- Repository structure is agreed.
- No unresolved critical security assumption is hidden.

## 3. Milestone 1: Application foundation

Tasks:
- Initialize Next.js with TypeScript.
- Configure pnpm workspaces if required.
- Configure linting and formatting.
- Establish environment variable validation.
- Add Drizzle and PostgreSQL connectivity after provider approval.
- Configure CI for lint, typecheck, and tests.

Acceptance:
- Clean dependency installation.
- Development server starts.
- Production build succeeds.
- Type checking and linting pass.
- CI runs on pull requests.
- No secrets are committed.

## 4. Milestone 2: Authentication and access control

Tasks:
- Implement approved authentication provider.
- Build registration, login, logout, and recovery flows.
- Create profile model.
- Add protected routes.
- Define learner, editor, and administrator permissions.
- Test unauthorized and cross-user access.

Acceptance:
- Authentication flows work.
- Protected routes reject unauthenticated users.
- Role checks execute server-side.
- Negative authorization tests pass.

## 5. Milestone 3: Learning experience

Tasks:
- Learning path catalogue.
- Course, module, and lesson rendering.
- MDX content pipeline.
- Enrollment.
- Lesson progress.
- Responsive learner dashboard.

Acceptance:
- Learners can browse published content.
- Draft content is not publicly accessible.
- Progress belongs to the correct learner.
- Mobile and keyboard accessibility are reviewed.

## 6. Milestone 4: Challenge and scoring system

Tasks:
- Challenge catalogue.
- Private answer configuration.
- Server-side verification.
- Submission rate limiting.
- Idempotent successful completion.
- Transactional points ledger.
- Leaderboard.

Acceptance:
- Correct answers are verified server-side.
- Incorrect answers do not award points.
- Duplicate submissions cannot duplicate awards.
- Private answers are not exposed.
- Scoring and authorization tests pass.

## 7. Milestone 5: Administration and release hardening

Tasks:
- Content administration.
- Challenge publication workflow.
- Audit events.
- Error monitoring.
- Dependency and secret scanning.
- Backup and recovery procedures.
- Accessibility and performance review.
- Security review.

Acceptance:
- Administrative operations are authorized and audited.
- Critical security findings are resolved.
- Recovery procedures are tested.
- Release checklist is complete.

## 8. Future milestones

After the MVP:
- French localization.
- Institutional accounts and reporting.
- Certificates with public verification.
- Payments, after business and legal review.
- Isolated lab control plane.
- MicroVM or equivalent lab workers after independent security review.

## 9. Development rules

- Work on feature branches.
- Use pull requests for review.
- Keep changes small and verifiable.
- Add tests for security-sensitive behavior.
- Review migrations before execution.
- Do not commit secrets or learner answer keys.
- Do not deploy without explicit approval.
- Do not introduce dependencies without a clear reason.
- Update documentation when architecture changes.

## 10. Release principle

A feature is not complete merely because its interface works. It must satisfy its functional requirements, authorization rules, failure behavior, tests, and operational requirements.

## 11. Learning-to-practice progression

The learning-first model must be implemented as a core platform capability.

### Required progression

Study -> Knowledge Check -> Practical Exercise -> Mastery Assessment -> Next Module.

### Implementation tasks

- Define learning objectives for every module.
- Define lesson completion requirements.
- Define knowledge assessment requirements.
- Model exercise prerequisites.
- Implement server-side prerequisite evaluation.
- Record assessment attempts and outcomes.
- Track practical exercise completion independently.
- Implement mastery assessment results.
- Display locked exercises and their unmet requirements.
- Prevent duplicate or unauthorized completion records.

### Security requirements

- Never rely on frontend state to determine eligibility.
- Verify learner identity and progress on the server.
- Recheck prerequisites when an exercise is accessed or submitted.
- Use transactions where progress and rewards are updated together.
- Prevent replay and duplicate scoring.
- Audit administrative changes to prerequisite configuration.

### Acceptance criteria

A learner cannot access a restricted practical exercise before satisfying its prerequisites.

A learner who passes a knowledge check can unlock the corresponding practical exercise.

A learner who fails an assessment receives useful feedback and can revisit relevant lessons.

A learner's progress is independently recorded for study, assessment, practice, and mastery.

The system must have automated tests for authorized progression, unauthorized access, prerequisite bypass attempts, and duplicate completion.


## 12. Approved MVP architecture decisions

Implementation must follow `docs/architecture/DESIGN_DECISIONS.md`.

Before the first production schema migration:

- Configure the approved separate Supabase project.
- Integrate Supabase Auth.
- Implement learning-path enrollment.
- Finalize foreign keys, uniqueness constraints, and assessment configuration.
- Implement lesson, assessment, challenge, and module prerequisite relationships.
- Implement cycle detection for prerequisite changes.
- Implement server-side assessment grading with an 80% default knowledge-check threshold and explicitly configured mastery-assessment thresholds.
- Record every assessment attempt.
- Require practical completion and a passed mastery assessment for module mastery.
- Enforce one-time challenge point awards.
- Implement append-only points corrections and audit records.

Acceptance:

- No learner can bypass prerequisites through direct API requests.
- No browser-supplied score or completion flag is authoritative.
- Repeated successful challenge submissions cannot award duplicate points.
- Module mastery cannot be granted without both required practical completion and a passed mastery assessment.
- Tests cover prerequisite cycles, unauthorized progression, retries, and duplicate awards.
