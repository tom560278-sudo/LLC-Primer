# LLCPrimer Business Software Ecosystem — Rollback Guide

The original LLCPrimer website (`a2c94c8`, `4c94045`, `de79ca3` — sticky slim nav, homepage-only cookie toast, LinkedIn footer link) remains untouched on the **`main`** git branch.

## Safe Rollback Options

### Option 1: Return Completely to Original `main` Branch (Zero Risk to Live Baseline)
If you decide not to ship the Business Software expansion:
```powershell
git checkout main
```
Note: Keep or clean untracked files on `feat/business-software-ecosystem` first (`git add -A; git commit -m "WIP checkpoint"` on `feat/business-software-ecosystem` before switching to `main`). That way `main` matches commit `de79ca3` byte-for-byte while preserving all expansion work safely on the feature branch.

### Option 2: Temporarily Hide Public Discovery Without Deleting Pages
If you only want to hide public navigation while reviewing content:
1. Restore original `<header class="site-header">` and `<footer class="site-footer">` HTML across `109` pages + revert `.footer-grid` in `styles.css` from `repeat(4, 1fr)` back to `repeat(3, 1fr)`.
2. Remove `#business-software-discovery` from `index.html` and `#business-software-tools-section` from `tools.html`.
3. Remove new entries from `sitemap.xml` and `SITE_SEARCH_INDEX` in `app.js`.
