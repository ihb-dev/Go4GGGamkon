# First Codex task — Gamkon technical audit

Perform a read-only technical and product audit of this Laravel project. Do not modify any files in this first task.

## 1. Establish the actual project structure
- Identify the Laravel/PHP versions and required PHP extensions from the project files.
- Identify the web entry point and correct document root.
- Identify installation steps, including the installer route and any purchase-license activation requirement.
- Identify database engine/version assumptions and required scheduled tasks/cron jobs.
- Identify whether Composer dependencies are expected to be installed from `composer.lock`; do not assume the bundled vendor directory is required.

## 2. Map the product
Document the existing buyer, seller, admin, listing, order, subscription, wallet/deposit, payout, coupon, referral, messaging, and digital-delivery workflows. Mark features that are absent or unclear rather than guessing.

## 3. Security review
Prioritize:
- Authentication, authorization, admin access, IDOR, mass assignment, validation, CSRF, XSS, SQL injection, file upload/download and private digital-file access.
- Payment gateway callbacks/webhooks: signature verification, replay protection, idempotency, amount/currency/order matching, and failure handling.
- Wallet accounting, seller balances, refunds, withdrawals and payout controls.
- Scheduled jobs/cron endpoints, request timeouts, TLS verification, and secrets management.
- Production configuration, debug mode, headers, sessions, cookies, storage permissions, and exposed files.
For each finding provide severity (Critical/High/Medium/Low), exact file path and relevant function/route, impact, and a safe remediation recommendation. Distinguish confirmed vulnerabilities from items requiring runtime verification.

## 4. Algeria launch readiness
Assess what the existing code supports for:
- DZD currency and formatting.
- Arabic/French/RTL localization.
- Local payment integrations and whether they are technically integrated versus merely listed in settings.
- Seller onboarding, verification, commission calculation, refunds, and payout workflows.
Do not claim that any payment provider permits marketplace split payments or seller payouts without external contractual confirmation.

## 5. Deliverables
Return:
1. Executive summary.
2. Architecture and version facts with file references.
3. Buyer/seller/admin feature map.
4. Security findings table with severity, evidence, and remediation.
5. Installation/deployment blockers for a beginner using a hosting control panel without SSH.
6. A prioritized 14-day MVP plan, separating must-fix launch blockers from later enhancements.
7. A list of tests that should be run and which require credentials/services.

Do not modify files, run destructive commands, disable license checks, or use real payment credentials. If a fact cannot be established from the repository, state that explicitly.
