# LLCPrimer Business Software Ecosystem — Changelog

**Branch:** `feat/business-software-ecosystem` (branched from `main` at `de79ca3`)  
**Date:** 2026-12-13

## New Files Created
- **Product Data & Interactive Engine:**
  - `software-data.json` — Centralized structured catalog of 22 researched business software tools.
  - `software-data.js` — Global browser data script exporting `window.SOFTWARE_DATA`.
  - `software-tools.js` — Client-side engine for Software Directory filtering, 6-step Business Software Finder, Software Cost Calculator (integer-cent math), and 38-task Software Setup Checklist.
- **Public Ecosystem Pages (`73` HTML files at site root):**
  - `business-software.html` (Main Hub + Interactive Directory)
  - `8` Category Hubs (`accounting-bookkeeping-software.html`, `invoicing-payments-software.html`, `crm-sales-software.html`, `productivity-project-management-software.html`, `website-ecommerce-software.html`, `email-marketing-automation-software.html`, `documents-contracts-software.html`, `software-planning-hub.html`)
  - `6` Foundational Guides (`essential-software-for-new-llcs.html`, `how-to-choose-business-software.html`, `free-vs-paid-business-software.html`, `small-business-software-cost-guide.html`, `business-software-setup-checklist-guide.html`, `software-integrations-for-small-businesses.html`)
  - `18` Individual Product Reviews (FreshBooks, QuickBooks Online, Xero, Zoho Books, HubSpot CRM, Pipedrive, Zoho CRM, ClickUp, monday.com, Notion, Shopify, Wix, Squarespace, MailerLite, Brevo, Kit, PandaDoc, DocuSign)
  - `5` Side-by-Side Comparisons (`freshbooks-vs-quickbooks.html`, `quickbooks-vs-xero.html`, `hubspot-vs-pipedrive.html`, `clickup-vs-monday.html`, `shopify-vs-wix.html`)
  - `32` Category, Workflow, and Business-Stack Guides across Categories A–H
  - `3` Interactive Tool Pages (`business-software-finder.html`, `business-software-cost-calculator.html`, `business-software-checklist.html`)
- **Build Generators (`scripts/`):**
  - `layout-template.ps1`, `data-hubs.ps1`, `data-reviews.ps1`, `data-comparisons.ps1`, `data-foundations.ps1`, `data-guides-a-d.ps1`, `data-guides-e-h.ps1`, `data-tools.ps1`, `build-business-software.ps1`, `integrate-site.ps1`.
- **Internal Documentation (`docs/llcprimer-software-expansion/`):**
  - `BASELINE-AUDIT.md`, `IMPLEMENTATION-STATUS.md`, `CONTENT-INVENTORY.csv`, `RESEARCH-SOURCES.csv`, `ROUTE-AUDIT.csv`, `QA-REPORT.md`, `CHANGELOG.md`, `MAINTENANCE-GUIDE.md`, `ROLLBACK-GUIDE.md`, `FINAL-ACCEPTANCE.md`.

## Existing Files Modified
- `styles.css` — Added `Business Software` 2-column dropdown styles, Escape/focus-within keyboard states, 5-column `.footer-grid`, `.bs-*` components, `:focus-visible`, reduced-motion, and `@media print` rules.
- `app.js` — Added keyboard Escape/focus-within menu handling, `SITE_SEARCH_INDEX` (83 entries), and expanded `initSearch()` while guarding optional `stateData`.
- `index.html` — Added the single compact Business Software discovery section (`"Your LLC is formed. What's next?"`) before `#cta-section`.
- `tools.html` — Added Business Software Finder, Software Cost Calculator, and Software Setup Checklist cards to the tools directory.
- `109` Existing HTML Files — Updated `<header class="site-header">` (added 1 `Business Software` nav dropdown + tools links) and `<footer class="site-footer">` (added matching 5th `Business Software` column cleanly alongside existing columns and LinkedIn link).
- `ein-guide.html`, `best-business-bank-accounts.html`, `business-setup.html` — Added contextual post-formation links to accounting, invoicing, banking/bookkeeping separation, and Business Software guides.
- `privacy-policy.html` — Documented client-side `localStorage` usage (`llcprimer_sw_checklist_v1`) for the Software Setup Checklist.
- `how-we-review.html` — Added the Business Software Research Methodology section.
- `sitemap.xml` — Preserved all `109` existing URLs and appended `73` new canonical URLs (`182` total).
- `robots.txt` — Disallowed `/docs/` and `/scripts/` for public crawlers while preserving `Allow: /` and `Sitemap`.
