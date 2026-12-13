# LLCPrimer Business Software Ecosystem — Maintenance Guide

## 1. Updating Product Pricing, Features, or Affiliate URLs
1. Edit centralized records in `software-data.json` (and update `RESEARCH-SOURCES.csv` with the new verification date and official source URL).
2. Regenerate `software-data.js` from `software-data.json`:
   ```powershell
   $json = Get-Content software-data.json -Raw
   [System.IO.File]::WriteAllText("software-data.js", "window.SOFTWARE_DATA = $json;`n", (New-Object System.Text.UTF8Encoding($false)))
   ```
3. If review/comparison tables in static HTML also cite updated pricing, update the matching entries in `scripts/data-reviews.ps1`, `scripts/data-comparisons.ps1`, or `scripts/data-guides-*.ps1`, then rebuild all 73 HTML pages:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\build-business-software.ps1
   ```
   **PowerShell Quoting Rule:** Inside double-quoted `"..."` strings in `.ps1` scripts, always escape literal dollar amounts as `` `$29 `` (or use single quotes `'...'` / `@' ... '@`). Never use unescaped curly apostrophes (`’`) inside single-quoted PowerShell strings—use `&rsquo;` instead.

## 2. Managing Shared Header / Footer Across All Pages
- Source of truth for Business Software pages is `$script:SharedHeaderHtml` and `$script:SharedFooterHtml` inside `scripts/layout-template.ps1`.
- After modifying shared nav/footer HTML:
  1. Run `.\scripts\build-business-software.ps1` (updates the 73 Business Software pages).
  2. Run `.\scripts\integrate-site.ps1` (syncs `<header class="site-header">` and `<footer class="site-footer">` across all 109 original pages cleanly).

## 3. Adding Future Commercial / Affiliate Disclosures
- Do **not** add affiliate links or tracking scripts without merchant authorization and disclosure review.
- Keep `rel="noopener noreferrer sponsored"` on future commercial affiliate links and maintain centralized link references in `software-data.json` (`officialWebsiteUrl` vs future commercial URL fields).

## 4. Regenerating Sitemap & Running Verification
- When adding new root `.html` files, append canonical `<loc>https://llcprimer.com/<slug></loc>` entries in `sitemap.xml` (or rerun `scripts/integrate-site.ps1`).
- Verify zero broken internal hrefs and zero stripped `$` amounts by running the route audit snippet recorded in `QA-REPORT.md`.
