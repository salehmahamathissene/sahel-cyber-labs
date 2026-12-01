# Sahel Cyber Labs - Product Requirements

**Status:** Foundation draft
**Date:** December 2026
**Product:** Sahel Cyber Labs

## 1. Product vision

Sahel Cyber Labs is an Africa-first, globally accessible cybersecurity learning platform. It teaches practical cybersecurity through structured learning paths, lessons, quizzes, controlled challenges, and progressively more advanced practical exercises.

The platform aims to make high-quality cybersecurity education accessible to learners, universities, and organizations, including users with limited bandwidth and constrained budgets.

## 2. Target users

- Beginners learning cybersecurity fundamentals.
- Students studying computing, networking, and information security.
- Self-directed learners preparing for cybersecurity roles.
- Universities and training institutions (future institutional features).
- Companies seeking structured employee security training (future).

## 3. Product principles

1. Security and learner safety take priority over feature speed.
2. Learning content must be technically accurate and reviewed.
3. The platform must work well on mobile-sized screens.
4. Core learning experiences should be usable on limited bandwidth.
5. Pricing and infrastructure must be sustainable.
6. User progress and achievements must be verifiable.
7. No learner may access another learner's private data.
8. Public challenges must not create uncontrolled opportunities to attack real systems.
9. Features must be tested before being released.
10. Product claims must accurately describe what is implemented.

## 4. Initial learning areas

The initial curriculum is expected to cover:

- Cybersecurity Fundamentals
- Linux Essentials
- Networking Fundamentals
- Web Security
- Ethical Hacking
- Digital Forensics
- Security Operations (SOC)
- Cloud Security
- Penetration Testing
- Secure Software Engineering

The first learning path will be Cybersecurity Fundamentals. The exact curriculum and sequence require content review.

## 5. MVP scope

### Included

- Account registration, login, and logout.
- Basic learner profile.
- Protected learner dashboard.
- Learning path catalogue.
- Lessons with structured content.
- Basic quizzes.
- Enrollment and lesson progress tracking.
- Challenge catalogue.
- Server-side challenge answer verification.
- Points ledger and basic leaderboard.
- Basic administrative content management.
- Audit events for sensitive actions.
- English-language interface and content.

### Explicitly excluded

- Publicly accessible learner-controlled virtual machines.
- Arbitrary code execution on application servers.
- Public vulnerable services without isolated infrastructure.
- Payments and subscriptions.
- Certificates or claims of accreditation.
- University and corporate management portals.
- Real-time multiplayer challenges.
- Native mobile applications.
- User-submitted container images.

These exclusions may be reconsidered through documented architecture and security reviews.

## 6. Challenge safety requirements

MVP challenges must use static files, quizzes, simulations, or carefully controlled exercises.

- Challenge answers must be verified on the server.
- Secret answers and verification material must never be included in public client bundles.
- Challenge files must be reviewed before publication.
- Exercises must identify their authorized environment and scope.
- No challenge may instruct learners to attack real third-party systems.
- Live vulnerable applications require a separate security approval and isolated execution infrastructure.

## 7. Initial user roles

- Learner: access learning content and submit challenge answers.
- Content editor: create and update educational content.
- Administrator: manage platform configuration and authorized users.

Role assignment and authorization must be enforced server-side. Hiding a user interface element is not an authorization control.

## 8. MVP acceptance criteria

The MVP is not ready for release until:

- Users can register, authenticate, and log out securely.
- Protected pages reject unauthenticated requests.
- Learners can browse learning paths and lessons.
- Lesson progress is stored and correctly scoped to the learner.
- Challenge submissions are verified server-side.
- Correct submissions cannot award points repeatedly through replay.
- Leaderboard scores are derived from trusted records.
- Administrative actions are authorized and audited.
- Automated tests cover critical authorization and scoring behavior.
- Security review findings are addressed or explicitly accepted.
- Deployment, backup, recovery, and incident procedures are documented.

## 9. Success measures

Initial measures to evaluate:

- Learner registration and activation.
- Lesson completion rate.
- Challenge completion rate.
- Returning learners.
- Content quality reports.
- Platform availability and error rate.
- Infrastructure cost per active learner.

Metrics must be collected transparently and without unnecessary personal data.

## 10. Open product decisions

The following require explicit approval:

- Authentication provider.
- Database hosting provider.
- Exact initial curriculum and content ownership.
- Public contribution policy.
- Future pricing and institutional model.
- Timing and requirements for localization.

## 11. Core differentiator: Learn before practice

Sahel Cyber Labs follows a structured learning-to-practice model.

The platform must connect theoretical learning with practical application. Practical challenges are not intended to be isolated activities that learners can freely access without completing their required preparation.

### Required learning sequence

1. STUDY: Complete the required lessons, explanations, examples, and demonstrations.
2. TEST: Pass the associated knowledge checks.
3. PRACTISE: Unlock and complete the practical exercises associated with the studied subject.
4. DEMONSTRATE: Complete a mastery assessment that evaluates independent application.
5. ADVANCE: Unlock the next learning module when its prerequisites are satisfied.

### Progression rules

- Every structured module must define its learning objectives.
- Lessons may have required and optional status.
- Required knowledge checks must be completed before their associated practical exercises unlock.
- Knowledge checks must assess the concepts taught in the lessons.
- Practical exercises must require application of the relevant knowledge.
- Mastery assessments must evaluate the learner's ability to apply the subject independently.
- A learner must not unlock a restricted exercise by modifying browser state or calling an API directly.
- Prerequisites must be checked on the server.
- Failed assessments should provide useful feedback and direct learners to relevant learning material.
- Retakes and attempt limits must follow documented assessment policies.
- Accessibility and reasonable learning support must be considered when designing assessments.

### Important distinction

Reading a lesson is not proof of understanding.

Passing a quiz is not necessarily proof of practical competence.

Completing a practical challenge is evidence of application, but the platform should use a separate mastery assessment where appropriate.

### Example: Linux Essentials

1. Study Linux files and directories.
2. Study users, groups, and file permissions.
3. Pass the knowledge check on permissions.
4. Unlock a practical exercise involving file permissions.
5. Complete the exercise and explain the result.
6. Pass a final assessment.
7. Unlock the next module.

### Product acceptance criteria

- Practical exercises support explicit prerequisite definitions.
- The server evaluates learner eligibility before accepting restricted exercise access.
- Learners cannot bypass prerequisites through client-side manipulation.
- Progress is recorded separately for lessons, knowledge checks, practical exercises, and mastery assessments.
- Learners can see why an exercise is locked and what they must complete next.
- Administrators can configure prerequisites without exposing answer keys.
- Prerequisite changes do not silently invalidate historical learner records.

This learning-to-practice progression is a defining product requirement, not an optional feature.


## 12. Approved MVP progression and platform decisions

The following decisions are approved:

- Supabase Auth is the MVP authentication provider.
- The application uses a separate Supabase PostgreSQL project.
- Learners enroll in learning paths, not individual courses.
- Learning content is global in the MVP.
- Knowledge-check assessments use an 80% default passing threshold, configurable per assessment. Mastery-assessment thresholds are explicitly configured.
- Multiple assessment attempts are permitted and recorded.
- A practical exercise requires its configured lesson and knowledge-assessment prerequisites.
- Module mastery requires both required practical completion and a passed mastery assessment.
- Challenge points are awarded once per learner per challenge.
- Points corrections use compensating ledger entries and audit records.
- Prerequisite evaluation and progression decisions are enforced server-side.
- Prerequisite cycles are rejected.

The approved decisions are recorded in `docs/architecture/DESIGN_DECISIONS.md`.
