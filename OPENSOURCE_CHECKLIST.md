# Open Source Pre-release Checklist

Use this checklist before pushing the repository to GitHub or any public host.

## 1. Identity & branding
- [ ] Remove company names, product names, and abbreviations (for example: `xinhis`, `医汇`, `大连医汇`).
- [ ] Replace internal project codenames with generic names.
- [ ] Update `README.md` to describe the project, not the original company.
- [ ] Review docs and comments for references to internal teams, vendors, or clients.

## 2. Secrets & credentials
- [ ] Remove API keys, tokens, passwords, and private keys.
- [ ] Replace real cloud credentials with placeholders.
- [ ] Remove database credentials and connection strings that point to production.
- [ ] Review `.properties`, `.yml`, `.env`, and config classes for secrets.
- [ ] Verify `hospital.sql` contains no real PII or production data.

## 3. URLs & domains
- [ ] Replace internal domains, VPN addresses, and staging hosts with `example.com` or placeholders.
- [ ] Remove test-environment-only domains unless clearly labeled as examples.
- [ ] Check callback URLs, webhooks, OAuth redirect URIs, and CORS settings.

## 4. Personal data / privacy
- [ ] Remove or anonymize names, phone numbers, ID numbers, and emails.
- [ ] Remove patient, staff, or test records that are not necessary for the project.
- [ ] Review SQL fixtures and seed data for real identities.
- [ ] Review screenshots, assets, and sample payloads for embedded personal info.

## 5. Third-party & licensing
- [ ] Confirm dependencies allow redistribution under your chosen license.
- [ ] Add license, contributing, and code-of-conduct files if needed.
- [ ] Remove vendor-specific SDK samples that require a commercial agreement, or replace them with documented placeholders.

## 6. Build artifacts & tooling
- [ ] Add build outputs to `.gitignore` (`dist/`, `build/`, `target/`, `node_modules/`, IDE folders).
- [ ] Remove cached or generated artifacts from the repo history if they contain sensitive info.
- [ ] Review CI/CD configs for internal secrets or internal-only deployment targets.

## 7. Final review
- [ ] Run a repo-wide text search for company names, internal domains, and known secret patterns.
- [ ] Run `git grep` for high-risk terms such as `password`, `secret`, `token`, `apiKey`, `privateKey`.
- [ ] Review recent commits to ensure no sensitive data was pushed in prior history.
- [ ] If needed, rewrite history with `git filter-repo` or `BFG Repo-Cleaner` before making the repo public.

## Notes
- When in doubt, replace with a placeholder and document the required config in `README.md`.
- Keep architecture and feature descriptions; remove only operational identifiers.
