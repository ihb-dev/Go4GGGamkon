# Instructions for AI coding agents

You are working on a purchased Laravel-based digital marketplace script (Gamkon).

## Mandatory rules
- Begin with a read-only audit. Do not edit files until you have produced the audit report and proposed a staged plan.
- Preserve the existing product's core buyer, seller, listing, order, subscription, wallet, and admin workflows unless a change is explicitly requested.
- Do not bypass, remove, spoof, or weaken the purchase-license activation or validation mechanism.
- Never expose, print, commit, or request production secrets, API keys, passwords, payment credentials, or license purchase codes.
- Treat payment callbacks/webhooks, seller balances, payouts, authentication, file delivery, and admin permissions as security-critical.
- Do not claim a payment integration or marketplace payout flow is production-ready without verifying provider eligibility, signatures, idempotency, reconciliation, and applicable legal/commercial terms.
- Do not deploy or run migrations against a production database.
- Do not make broad refactors before documenting risks and obtaining approval.
- Keep changes small, testable, and isolated in feature branches/pull requests.
- Add or update tests for security-sensitive behavior and report tests that could not be run.

## Project context
- Target market initially: Algeria.
- Product direction: a multi-vendor marketplace for lawful digital products, software licenses, authorized game top-ups/cards, design assets, and subscriptions whose resale is explicitly permitted.
- Prohibit stolen accounts, compromised credentials, unauthorized account resale, pirated software, and subscriptions resold contrary to provider terms.
- Keep the brand name configurable; do not hardcode an unconfirmed brand name throughout the application.
- The project archive originally included a `.env` file. It has intentionally been excluded from this repository package. Create local environment settings from safe examples only; never recreate secrets from memory or source archives.

## First task
Read `CODEX_TASK.md` and complete only the requested initial audit. Return findings with file paths and severity, then propose a prioritized implementation plan. Do not implement changes in the first pass.
