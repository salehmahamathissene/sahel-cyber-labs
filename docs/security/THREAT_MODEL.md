# Sahel Cyber Labs Threat Model

**Status:** Initial draft
**Date:** December 2026
**Scope:** MVP trusted learning platform

## 1. Security objectives

Protect:
- Learner accounts and sessions.
- Personal information.
- Organization and membership data.
- Private educational content and answer keys.
- Challenge verification and scoring integrity.
- Administrative capabilities.
- Platform availability and infrastructure credentials.

Preserve:
- Confidentiality.
- Integrity.
- Availability.
- Accountability.
- Separation between learners and organizations.

## 2. Assets

| Asset | Security requirement |
|---|---|
| Authentication credentials and sessions | Confidentiality and integrity |
| Learner profiles | Privacy and access control |
| Organization memberships | Tenant isolation |
| Challenge answer material | Confidentiality |
| Points ledger | Integrity |
| Learning progress | Integrity and privacy |
| Admin accounts | Strong access control |
| Database credentials | Confidentiality |
| Audit records | Integrity and restricted access |
| Downloadable challenge files | Integrity and malware review |

## 3. Threat actors

- Unauthenticated internet users.
- Malicious authenticated learners.
- Learners attempting to access other accounts.
- Users attempting to manipulate scores.
- Compromised administrator accounts.
- Malicious or compromised dependencies.
- Attackers exploiting application or infrastructure vulnerabilities.
- Future lab users attempting to escape isolated environments.

## 4. Trust boundaries

1. Browser to application server.
2. Application server to database.
3. Learner to another learner's data.
4. Organization to another organization.
5. Public content to private challenge configuration.
6. Administrator to learner-facing functionality.
7. Future trusted platform to untrusted lab infrastructure.

## 5. Threat scenarios and controls

### Authentication and session attacks

Threats:
- Credential stuffing.
- Session theft.
- Account enumeration.
- Weak password recovery.
- OAuth callback abuse.

Controls:
- Use a maintained authentication implementation.
- Secure, HTTP-only, appropriately scoped cookies.
- Validate OAuth redirect and callback behavior.
- Apply login and recovery rate limits.
- Avoid exposing whether an account exists unnecessarily.
- Protect sensitive account changes with re-authentication where appropriate.
- Provide a documented account recovery process.

### Broken access control

Threats:
- Accessing another learner's progress.
- Changing a role through a client request.
- Accessing another organization's records.
- Calling administrative endpoints directly.

Controls:
- Centralized server-side authorization.
- Deny-by-default access.
- Verify resource ownership for every sensitive operation.
- Enforce organization membership and role checks.
- Add negative authorization tests.
- Treat all client-provided identifiers and roles as untrusted.

### Challenge answer disclosure

Threats:
- Flags embedded in client JavaScript.
- Answer keys included in public content.
- Sensitive API responses.
- Repository history exposing private answers.

Controls:
- Keep verification material server-side.
- Separate public challenge metadata from private verification configuration.
- Review API response schemas.
- Scan commits and build artifacts for secrets.
- Do not commit real answer keys to public repositories.

### Scoring manipulation

Threats:
- Replaying correct submissions.
- Concurrent duplicate submissions.
- Forging point values.
- Editing scores through client requests.
- Race conditions in leaderboard updates.

Controls:
- Calculate scores on the server.
- Use database transactions.
- Enforce uniqueness for a learner's successful completion where appropriate.
- Keep a trusted append-only points ledger.
- Do not accept point amounts from clients.
- Audit scoring and administrative corrections.

### Abuse and denial of service

Threats:
- Submission flooding.
- Login abuse.
- Expensive endpoint requests.
- Automated scraping.

Controls:
- Rate limits on authentication and submissions.
- Request size and pagination limits.
- Database query limits and timeouts.
- Monitoring and alerting.
- Abuse response procedures.

### Cross-site scripting and request forgery

Threats:
- Malicious lesson or challenge content.
- Stored or reflected XSS.
- Unauthorized browser-originated actions.

Controls:
- Sanitize untrusted rendered content.
- Avoid unsafe HTML rendering.
- Use an appropriately configured Content Security Policy.
- Apply CSRF protections where required by the authentication and request model.
- Validate origins for sensitive browser requests.
- Test security headers in deployed environments.

### Supply-chain compromise

Threats:
- Vulnerable dependencies.
- Compromised packages.
- Malicious build scripts.
- Leaked CI credentials.

Controls:
- Keep dependencies minimal.
- Commit the package manager lockfile.
- Review dependency changes.
- Enable automated dependency and secret scanning.
- Use least-privilege CI permissions.
- Protect deployment secrets.

### Future lab compromise

Threats:
- Container or VM escape.
- Access to cloud metadata.
- Lateral movement.
- Resource exhaustion.
- Abuse against external targets.

MVP control: do not provision learner-controlled execution environments.

Before launch of any public lab system, require a separate architecture and security review covering isolation, networking, quotas, credential separation, monitoring, cleanup, and emergency termination.

## 6. Logging and privacy

- Record security-relevant events.
- Never log passwords, session tokens, raw challenge flags, or secrets.
- Restrict access to audit logs.
- Define retention periods.
- Minimize IP address and personal data collection.
- Document the purpose of collected data.
- Protect logs against unauthorized modification.

## 7. Security testing requirements

Before public release:
- Authentication and authorization tests.
- Cross-user and cross-organization access tests.
- Challenge answer confidentiality tests.
- Duplicate submission and scoring tests.
- Input validation tests.
- Security header checks.
- Dependency and secret scanning.
- Backup and recovery test.
- Review of administrative workflows.

## 8. Incident response

Maintain procedures for:
- Suspected account compromise.
- Exposed credentials or answer keys.
- Unauthorized data access.
- Scoring manipulation.
- Dependency compromise.
- Service abuse or outage.

Each incident should have an owner, severity, containment action, investigation record, recovery procedure, and post-incident review.

## 9. Residual risks

This document is an initial threat model, not a security certification or proof that the platform is secure.

Threats must be reviewed as implementation details, integrations, hosting, and product scope become known.

## 10. Learning progression and assessment integrity

Threats:

- Learners bypassing required lessons.
- Learners changing client-side completion state.
- Forged assessment scores.
- Direct API access to locked exercises.
- Replaying successful submissions.
- Unauthorized modification of prerequisite rules.
- Disclosure of assessment answer keys.

Controls:

- Evaluate progression on the server.
- Store assessment outcomes in trusted database records.
- Never accept a client-supplied passed status or score as authoritative.
- Verify exercise eligibility on every restricted access path.
- Protect assessment answers from public queries and client bundles.
- Use transactions and idempotency protections for completion and scoring.
- Restrict prerequisite configuration to authorized content administrators.
- Audit changes to assessment and prerequisite configuration.
- Test direct API requests that attempt to bypass the learning sequence.

Acceptance: a learner cannot access a restricted exercise or obtain progression credit merely by manipulating browser state, request parameters, or client-side API calls.


### Approved MVP security and integrity requirements

- Supabase Auth identity and sessions must be validated server-side.
- The Sahel Cyber Labs database project must be separate from unrelated products.
- No client-supplied score, passed flag, completion flag, or points value is authoritative.
- Assessment grading and pass decisions are performed server-side.
- Every restricted exercise access and submission path checks prerequisites.
- Mastery cannot be granted without both practical completion and a passed mastery assessment.
- Challenge point awards are idempotent and cannot be duplicated through replay.
- Points corrections require privileged authorization, compensating entries, and audit records.
- Prerequisite changes must be authorized, validated, and audited.
- Prerequisite cycles and self-dependencies must be rejected.

Acceptance: no client-supplied completion flag, score, or prerequisite bypass can grant access, module mastery, or points. All approved decisions in `DATABASE_DESIGN.md` Section 8 and `DESIGN_DECISIONS.md` must be enforced server-side.
