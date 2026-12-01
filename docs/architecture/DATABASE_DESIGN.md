# Database Design

**Status:** Initial logical design
**Date:** December 2026

## 1. Database principles

- PostgreSQL is the approved relational database.
- Drizzle ORM is the approved schema and migration tool.
- Database constraints enforce important integrity rules.
- Authorization is enforced server-side.
- Row Level Security may provide additional protection where supported and correctly configured.
- Schema changes must use reviewed, version-controlled migrations.
- Production migrations must have a recovery plan.

## 2. Authentication identity

Supabase Auth is the approved authentication provider.

- Authentication identities are managed by the separate Sahel Cyber Labs Supabase project's `auth.users` table.
- `profiles.user_id` references the corresponding authentication identity.
- The application must not create a second independent password store.
- Authentication identity and session validity must be verified server-side.
- Do not reuse another product's Supabase project or credentials.

## 3. Initial logical entities

### Profiles

- `user_id`: primary key and reference to the authentication identity.
- `username`: unique public handle.
- `display_name`.
- `bio`: optional.
- `country_code`: optional and validated.
- `avatar_path`: optional private or controlled storage reference.
- `created_at`.
- `updated_at`.

### Organizations

- `id`.
- `name`.
- `slug`: unique.
- `type`: university or company initially; individual ownership may be represented without requiring an organization.
- `created_at`.
- `updated_at`.

### Organization memberships

- `organization_id`.
- `user_id`.
- `role`.
- `created_at`.

Enforce a unique membership for each organization and user pair.

### Learning paths

- `id`.
- `slug`: unique.
- `title`.
- `description`.
- `difficulty`.
- `publication_status`.
- `created_at`.
- `updated_at`.

### Courses, modules, and lessons

Use stable IDs and explicit parent relationships.

- Courses belong to a learning path or have a separately defined reusable relationship.
- Modules belong to courses.
- Lessons belong to modules.
- Ordering must be explicit.
- Publication status must be checked before learner access.

### Enrollments

- `id`.
- `user_id`.
- `learning_path_id` or `course_id`, according to the chosen enrollment model.
- `status`.
- `created_at`.
- `completed_at`.

Define uniqueness to prevent unintended duplicate active enrollments.

### Lesson progress

- `id`.
- `user_id`.
- `lesson_id`.
- `status`.
- `completed_at`.
- `updated_at`.

Enforce uniqueness on `(user_id, lesson_id)` unless a deliberate attempt/history model is introduced.

### Challenges

Public challenge metadata:
- `id`.
- `slug`.
- `title`.
- `description`.
- `category`.
- `difficulty`.
- `points`.
- `publication_status`.
- `created_at`.
- `updated_at`.

Private verification configuration:
- `challenge_id`.
- `flag_hash` or keyed verification value.
- `verification_version`.
- `updated_at`.

Private verification material must not be accessible through public queries or client bundles.

### Flag submissions

- `id`.
- `user_id`.
- `challenge_id`.
- `is_correct`.
- `created_at`.
- `request_id` or idempotency key where appropriate.

Do not store raw submitted flags. Do not log them.

### Points ledger

- `id`.
- `user_id`.
- `amount`.
- `reason`.
- `reference_type`.
- `reference_id`.
- `created_at`.

Treat the ledger as append-only for ordinary application roles. Corrections should use explicit compensating entries, not silent edits.

### Challenge completion awards

Use a dedicated record to enforce one successful points award per learner and challenge.

Suggested fields:

- `id`.
- `user_id`.
- `challenge_id`.
- `points_ledger_entry_id`, foreign key to the points ledger entry.
- `awarded_at`.

Integrity requirements:

- Enforce a database UNIQUE constraint on `(user_id, challenge_id)`.
- Enforce a UNIQUE constraint on `points_ledger_entry_id`.
- Create the ledger entry and challenge award record in one database transaction.
- A repeated successful submission must not create another award record or points ledger award.
- Keep the award record as the idempotency record. Do not delete it to enable another award.
- Corrections must use separate compensating ledger entries and must not erase the original award record.

The application must verify that the award record, learner, challenge, and referenced ledger entry agree. The transaction must roll back if either record cannot be created.

### Audit logs

- `id`.
- `actor_id`, nullable for system events.
- `action`.
- `resource_type`.
- `resource_id`.
- `metadata`, restricted to non-secret information.
- `created_at`.

### Future entities

- Lab sessions.
- Certificates.
- Organization training assignments.
- Payments and subscriptions.

Do not create these tables until their requirements and security implications are defined.

## 4. Integrity and indexing

Expected constraints and indexes include:

- Unique username.
- Unique organization slug.
- Unique `(organization_id, user_id)` membership.
- Unique `(user_id, lesson_id)` progress record.
- Foreign keys for relationships.
- Indexes on frequently queried user, challenge, organization, and timestamp fields.
- Appropriate indexes for leaderboard aggregation.
- Constraints on allowed status and role values.

Use database transactions for operations that update submissions, completion state, and points.

## 5. Authorization and tenant isolation

- Every private record must have an explicit ownership or access rule.
- Organization access requires verified membership and permission.
- Never trust an organization ID supplied by the browser.
- Administrative access must be checked on the server.
- Database policies, where enabled, must be tested independently.
- Service credentials must never reach the browser.
- Use least-privilege database roles where practical.

## 6. Deletion and retention

Define deletion behavior per relationship.

Do not cascade-delete audit history, financial records, or scoring history without an explicit retention policy and legal review.

Account deletion and anonymization requirements must be designed before public launch.

## 7. Migration policy

- Every schema change is a migration.
- Review generated SQL before applying it.
- Test migrations against a development database.
- Back up production before risky changes.
- Never run destructive production migrations without explicit approval and a recovery plan.
- Keep schema and migration history in version control.

## 8. Approved MVP database decisions

The following decisions are approved for the MVP and guide the initial schema and migrations.

### 8.1 Authentication identity

- Use Supabase Auth.
- `profiles.user_id` references the Supabase authentication identity.
- The application must not create a separate password store.
- Authentication and session validation must use the approved Supabase Auth integration.
- The Sahel Cyber Labs Supabase project must be separate from other products and environments.

### 8.2 Enrollment

- Learners enroll in learning paths.
- Course-level enrollment is excluded from the MVP.
- Enforce one enrollment per learner and learning path.
- Enrollment status and completion timestamps must be stored.

### 8.3 Challenge completion and points

- A successful challenge awards points only once per learner.
- Subsequent submissions may be retained for history, but must not create duplicate awards.
- Enforce idempotency with a UNIQUE `(user_id, challenge_id)` constraint in `challenge_completion_awards` and transactional server-side operations.
- Never trust points or completion status supplied by the browser.

### 8.4 Points corrections

- The points ledger is append-only for ordinary application roles.
- Corrections use compensating entries with explicit reasons and references to the original award.
- Only authorized administrators may create corrections.
- Every correction must create an audit event.
- Normal learners and content editors cannot edit ledger entries.

### 8.5 Retention and account deletion

Before public launch, document and test the retention and deletion policy for profiles, submissions, assessment attempts, progress, points, and audit events.

Do not silently cascade-delete historical scoring or audit records. Apply the approved legal, privacy, and retention requirements.

### 8.6 Organization scope

- MVP learning content is global.
- Organization-owned private content and organization-specific learning assignments are excluded.
- Organization features must not be implied by merely having organization-related entities in the initial logical design.

### 8.7 Assessment policy

- Knowledge assessments require a passing score before associated practical exercises unlock.
- The default knowledge assessment threshold is 80%.
- The threshold is configurable per assessment.
- Multiple attempts are permitted and recorded independently.
- The server calculates scores and pass results.
- The MVP must not trust client-supplied scores or pass flags.
- Attempt limits, if introduced for a particular assessment, must be explicit configuration rather than an undocumented global assumption.

### 8.8 Module mastery

Module mastery requires both:

1. Completion of the required practical exercise or exercises.
2. Passing the module's mastery assessment.

A passed knowledge check alone does not establish practical competence.

A completed practical exercise alone does not establish module mastery.

The progression service must verify both requirements before recording module mastery.

### 8.9 Prerequisite rules

- MVP prerequisite types are lesson completion, assessment passage, and practical challenge completion where required for mastery.
- A practical challenge may require multiple lessons and assessments.
- All required prerequisites must be satisfied.
- Prerequisite cycles must be rejected when content relationships are created or changed.
- Unpublished or unavailable prerequisite content must not silently unlock restricted activities.
- Prerequisite changes must be authorized and audited.
- The server is the authority for every progression decision.

## 9. Learning progression data model

The database must distinguish studying, knowledge assessment, practical application, and mastery.

### Learning objectives

For the MVP, learning objectives belong to modules.

Suggested fields:

- `id`.
- `module_id`, foreign key to the owning module.
- `description`.
- `created_at`.

Lesson-level objective relationships can be introduced later through a reviewed schema change.

### Assessments

For the MVP, assessments belong to modules.

Assessments support two types:

- `knowledge_check`: verifies understanding before practice.
- `mastery`: evaluates the learner's ability to apply knowledge after the required practical work.

Suggested fields:

- `id`.
- `module_id`, foreign key to the owning module.
- `type`.
- `title`.
- `passing_score`, a configurable numeric threshold from 0 through 100.
- Use 80 as the default passing threshold for knowledge-check assessments.
- Configure mastery-assessment thresholds explicitly; do not assume the knowledge-check default applies automatically.
- `publication_status`.
- `created_at`.

The server must apply the configured threshold when grading an attempt.

### Assessment questions

Suggested fields:

- `id`.
- `assessment_id`.
- `question_type`.
- `question_content`.
- `display_order`.

Correct answers, grading rules, and other private assessment configuration must be stored separately from publicly readable question content.

### Assessment attempts

Suggested fields:

- `id`.
- `assessment_id`.
- `user_id`.
- `attempt_number`.
- `score`.
- `passed`.
- `started_at`.
- `completed_at`.

Requirements:

- The server calculates the score and pass result.
- The browser cannot submit an authoritative score or passed status.
- Each attempt is retained according to the documented data retention policy.
- Enforce a UNIQUE constraint on `(user_id, assessment_id, attempt_number)`.
- Enforce a valid score range from 0 through 100 and store the server-calculated result.
- Apply the configured retry and attempt-limit policy.

### Module prerequisites

`module_prerequisites` defines the requirements for unlocking a module.

Suggested fields:

- `id`.
- `module_id`, foreign key to the target module.
- `required_lesson_id`, nullable foreign key to a required lesson.
- `required_assessment_id`, nullable foreign key to a required assessment.
- `required_challenge_id`, nullable foreign key to a required practical challenge.
- `created_at`.

A database CHECK constraint must require exactly one of `required_lesson_id`, `required_assessment_id`, and `required_challenge_id` to be populated.

Multiple rows may be associated with one target module. All required rows must be satisfied before the module unlocks.

### Challenge prerequisites

`challenge_prerequisites` defines the requirements for unlocking a practical exercise.

Suggested fields:

- `id`.
- `challenge_id`, foreign key to the target challenge.
- `required_lesson_id`, nullable foreign key to a required lesson.
- `required_assessment_id`, nullable foreign key to a required assessment.
- `created_at`.

A database CHECK constraint must require exactly one of `required_lesson_id` and `required_assessment_id` to be populated.

Use unique constraints or unique indexes to prevent duplicate prerequisite relationships.

This explicit design allows PostgreSQL to enforce referential integrity. Additional prerequisite types should be introduced through reviewed schema changes rather than unchecked polymorphic references.

### Assessment prerequisites

`assessment_prerequisites` defines what must be completed before an assessment can be attempted.

Suggested fields:

- `id`.
- `assessment_id`, foreign key to the target assessment.
- `required_lesson_id`, nullable foreign key to a required lesson.
- `required_assessment_id`, nullable foreign key to a required assessment.
- `required_challenge_id`, nullable foreign key to a required practical challenge.
- `created_at`.

A database CHECK constraint must require exactly one prerequisite reference to be populated per row.

For a mastery assessment, the required practical challenge or challenges must be completed before the assessment becomes available.

Multiple prerequisite rows may be associated with one assessment. All required prerequisites must be satisfied.

Use unique constraints to prevent duplicate prerequisite relationships. Validate relationships to reject cycles and invalid self-dependencies.


### Lesson progress

Suggested fields:

- `id`.
- `user_id`.
- `lesson_id`.
- `status`.
- `started_at`.
- `completed_at`.

Enforce one current progress record per learner and lesson unless a separately designed lesson-attempt history is required.

### Practical exercise progress

Suggested fields:

- `id`.
- `user_id`.
- `challenge_id`.
- `status`.
- `started_at`.
- `completed_at`.

Define retry behavior explicitly. Preserve submission history where required, and prevent duplicate successful completion from awarding points repeatedly.

### Module mastery

Suggested fields:

- `id`.
- `user_id`.
- `module_id`.
- `status`.
- `achieved_at`.

Mastery must be recorded separately from lesson completion and knowledge-check completion.

For the MVP, module mastery is awarded only when the required practical exercise or exercises are complete and the module mastery assessment has been passed. Record the resulting mastery state through a server-side operation.

### Data integrity and progression rules

- All learner progress must be scoped to the authenticated learner.
- Assessment grading must happen on the server.
- Restricted exercise access requires server-side prerequisite evaluation.
- Historical assessment attempts must not be silently overwritten.
- Prerequisite changes must be authorized and auditable.
- Validate prerequisite relationships to prevent invalid progression and cycles.
- Use transactions for assessment completion, exercise completion, and associated scoring operations that must succeed together.
- Database foreign keys, unique constraints, and CHECK constraints must enforce the integrity rules they can represent.
