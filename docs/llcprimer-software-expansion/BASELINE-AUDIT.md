# LLCPrimer Baseline Audit Report

**Audit Date:** 2026-12-13  
**Branch:** `feat/business-software-ecosystem` (branched from `main` at commit `de79ca3`)  
**Workspace Path:** `D:\LLC-Primer-main`  
**Production Domain:** `https://llcprimer.com`

---

## 1. Architecture & Runtime Environment
- **Site Architecture:** Pure static HTML5 + Vanilla CSS (`styles.css`) + Vanilla JS (`app.js`, `state-data.js`, `state-data.json`).
- **Hosting / Deployment Config (`vercel.json`):** Static deployment with `"cleanUrls": true` and `"trailingSlash": false`. No build command configured (`fb46fab` removed `buildCommand` for zero-config static deployment).
- **Routing Convention:** Flat root-level `.html` files (e.g., `start-llc.html`, `llc-cost-calculator.html`, `northwest-registered-agent-review.html`), served cleanly without `.html` extension on Vercel.
- **Unused/Legacy App Directory (`app/`):** Contains `app/robots.js` and `app/sitemap.js` (Next.js App Router metadata helpers from an earlier repo phase; not executed in static deployment).
- **Scripts Directory (`scripts/`):** Contains `scripts/generate-sitemap.js` (Node.js script used to regenerate `sitemap.xml`). Note: Node.js and Python are not currently installed on PATH in this Windows environment; PowerShell 5.1, Git `2.56.1`, Microsoft Edge, and Google Chrome are available.

---

## 2. Baseline Route & Content Inventory (109 HTML Routes)
- **Homepage (1):** `index.html`
- **Publisher & Legal Pages (7):** `about.html`, `affiliate-disclosure.html`, `contact.html`, `editorial-policy.html`, `how-we-review.html`, `privacy-policy.html`, `terms-of-service.html`
- **50-State LLC Guides (50):** `how-to-start-llc-in-alabama.html` through `how-to-start-llc-in-wyoming.html`
- **Tools & Calculators (7):** `llc-annual-report-tracker.html`, `llc-cost-calculator.html`, `llc-startup-cost-estimator.html`, `quiz.html`, `sos-search.html`, `start-llc.html`, `tools.html`
- **Formation, Banking, Tax, Comparison & Non-Resident Guides (44):** `bank-account-for-non-residents.html`, `best-business-bank-accounts.html`, `best-llc-formation-services.html`, `best-llc-services.html`, `best-registered-agent-services.html`, `best-state-for-non-us-residents.html`, `best-state-to-form-an-llc.html`, `business-setup.html`, `dba-vs-llc.html`, `do-llc-get-1099.html`, `doola-vs-northwest.html`, `ein-guide-for-non-residents.html`, `ein-guide.html`, `how-are-llcs-taxed.html`, `how-much-does-an-llc-cost.html`, `how-to-dissolve-an-llc.html`, `how-to-pay-yourself-llc.html`, `llc-business-insurance.html`, `llc-cost-for-non-residents.html`, `llc-for-amazon-etsy-sellers.html`, `llc-for-real-estate.html`, `llc-for-rental-property.html`, `llc-guide.html`, `llc-tax-benefits.html`, `llc-vs-corporation.html`, `llc-vs-scorp.html`, `llc-vs-sole-proprietorship.html`, `multi-member-llc.html`, `non-resident-llc-guide.html`, `northwest-registered-agent-review.html`, `northwest-vs-legalzoom.html`, `operating-agreement.html`, `pllc-vs-llc.html`, `registered-agent-guide.html`, `series-llc.html`, `single-member-llc.html`, `tailor-brands-vs-legalzoom.html`, `tailor-brands-vs-northwest.html`, `tailor-brands-vs-zenbusiness.html`, `virtual-business-address.html`, `what-is-an-llc.html`, `zenbusiness-vs-bizee.html`, `zenbusiness-vs-legalzoom.html`, `zenbusiness-vs-northwest.html`
- **Total Baseline Indexable Pages:** 109 (matching `sitemap.xml` count).

---

## 3. Design System Tokens (`styles.css`)
- **Brand Colors:**
  - `--bg-canvas`: `#FFFFFF`
  - `--bg-secondary`: `#F8FAFC`
  - `--bg-section`: `#F1F5F9`
  - `--color-navy` / `--bg-header` / `--text-main`: `#12304A`
  - `--color-primary` (Teal): `#159A9C`
  - `--color-primary-hover`: `#0E7490`
  - `--color-sand` (Gold Accent): `#F59E0B`
  - `--text-body`: `#334155`
  - `--text-muted`: `#64748B`
  - `--border-color`: `#E2E8F0`
  - `--bg-footer`: `#12304A` (explicit `.site-footer` override)
- **Typography:**
  - `--font-heading`: `'Montserrat', -apple-system, BlinkMacSystemFont, sans-serif`
  - `--font-body`: `'Poppins', -apple-system, BlinkMacSystemFont, sans-serif`
- **Header & Navigation:**
  - Sticky header (`.site-header`, `90px` -> `66px` on scroll via `initSlimHeaderOnScroll()` in `app.js`).
  - 6 existing nav items: `Start an LLC`, `LLC Services`, `LLC Guides`, `Business Setup`, `Tools`, `Non-Residents`.
  - Mobile breakpoint at `1140px` (hamburger toggle `#mobileNavToggle` + `#primaryNavMenu`).
- **Footer:**
  - 4-column grid (`.footer-grid` -> `1.5fr repeat(3, 1fr)`): Brand + Inquiries + LinkedIn (`https://www.linkedin.com/company/llcprimer/`), Popular States, Free Calculators, Publisher Trust.
- **Search Modal:**
  - `#searchModalOverlay` triggered by `.search-trigger` button or `Ctrl+K` / `Cmd+K` (`app.js` `initSearch()`). Currently searches only `stateData` (50 U.S. states).

---

## 4. Pre-Existing Issues & Observations
1. **No Package Manager / Build Step:** `package.json` does not exist; site is pure static HTML/CSS/JS.
2. **Existing `app/` Directory:** `app/sitemap.js` and `app/robots.js` are present from an earlier Next.js setup, though `vercel.json` deploys static root files directly. Both `scripts/generate-sitemap.js`, `app/sitemap.js`, and `sitemap.xml` should be kept aligned.
3. **Inline CSS Duplication:** Several existing guide/tool pages define scoped `<style>` blocks (`.guide-content-container`, `.matrix-table`, `.toc-card-box`, `.faq-accordion-item`, `.tool-hero-card`, etc.) alongside `styles.css`.
4. **Search Scope:** Existing modal search only indexes state guides, not non-state guides or tools. Expanding it to include Business Software hubs, guides, reviews, comparisons, and tools while preserving all 50 state queries satisfies Section 26 cleanly.
5. **Cookie Consent Toast:** Restricted strictly to the homepage (`index.html` / `/`) in `app.js`.
6. **JSON-LD & Open Graph:** Existing baseline HTML pages generally omit `application/ld+json` and Open Graph tags; new pages will include complete valid metadata and schema per Sections 33 and 36.
