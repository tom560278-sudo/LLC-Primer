# LLCPrimer Business Software Ecosystem — Changelog

**Current Branch:** `main` (consolidated from `feat/business-software-ecosystem`)  
**Updated:** 2026-12-14

## Initial Release (`fca6167`, `6b52ff7`)
- Added `software-data.json`, `software-data.js` (22 researched tools), `software-tools.js`, `styles.css` (`.bs-*`, header dropdowns, 5-column footer), `app.js` (`SITE_SEARCH_INDEX`), `scripts/*.ps1`, and `73` static Business Software HTML pages.
- Integrated `Business Software` header dropdown & 5-column footer across all `109` original HTML files, compact discovery card on `index.html`, 3 interactive tools on `tools.html`, contextual links (`ein-guide.html`, `best-business-bank-accounts.html`, `business-setup.html`), `privacy-policy.html`, `how-we-review.html`, `sitemap.xml` (`182` URLs), and `robots.txt`.

## Post-Implementation Audit Corrections (2026-12-14)
- **QA-01 Fix:** Added `#software-guides` and `#software-reviews` section IDs to `scripts/data-hubs.ps1` (`business-software.html`) and updated `scripts/layout-template.ps1` + all `182` HTML footers so `Software Guides & Reviews` links to `business-software.html#software-guides`.
- **QA-02 Fix:** Updated `scripts/integrate-site.ps1` and `app.js` so all `109` legacy HTML files use consistent `<h3 id="searchModalTitle">Search LLC Guides, Software &amp; Tools</h3>` + placeholder/ARIA attributes matching the `73` new pages.
- **QA-04 Fix:** Expanded `editorial-policy.html` Sections 1–3 to explicitly cover software pricing/documentation verification, free/manual alternatives, and brand-only attribution.
- **Vercel Deployment Isolation:** Added `.vercelignore` excluding `docs/`, `scripts/`, and `*.zip` so internal audit artifacts are never exposed publicly on Vercel preview deployments.
- **Editorial Enrichment & Copy Cleanup:** Fixed `"Track 39"` -> `"Track 38"` in `scripts/data-hubs.ps1`, enriched 17 short guides + `#73` checklist context across `scripts/data-guides-a-d.ps1`, `scripts/data-guides-e-h.ps1`, and `scripts/data-tools.ps1` so all `73/73` requirements pass `REQUIREMENTS-RECONCILIATION.csv`.
- **Evidence Documentation:** Generated `REQUIREMENTS-RECONCILIATION.csv`, updated `QA-REPORT.md`, `IMPLEMENTATION-STATUS.md`, `FINAL-ACCEPTANCE.md`, and archived `LLCPRIMER_FINAL_QA_PACKAGE.zip` outside the public web root.
