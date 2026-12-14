$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

. (Join-Path $PSScriptRoot "layout-template.ps1")
. (Join-Path $PSScriptRoot "data-hubs.ps1")
. (Join-Path $PSScriptRoot "data-reviews.ps1")
. (Join-Path $PSScriptRoot "data-comparisons.ps1")
. (Join-Path $PSScriptRoot "data-foundations.ps1")
. (Join-Path $PSScriptRoot "data-guides-a-d.ps1")
. (Join-Path $PSScriptRoot "data-guides-e-h.ps1")
. (Join-Path $PSScriptRoot "data-tools.ps1")

$allNewPages = @()
$allNewPages += $script:HubPages
$allNewPages += $script:ReviewPages
$allNewPages += $script:ComparisonPages
$allNewPages += $script:FoundationPages
$allNewPages += $script:GuidesADPages
$allNewPages += $script:GuidesEHPages
$allNewPages += $script:ToolPages

$newFileSet = @{}
foreach ($p in $allNewPages) { $newFileSet[$p.FileName] = $true }

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

# --------------------------------------------------------------------------
# 1. Update Header and Footer across all 109 existing HTML pages
# --------------------------------------------------------------------------
$existingHtmlFiles = Get-ChildItem -File -Filter *.html | Where-Object { -not $newFileSet.ContainsKey($_.Name) }
$updatedHeaderFooterCount = 0

foreach ($f in $existingHtmlFiles) {
  $content = [System.IO.File]::ReadAllText($f.FullName)
  $orig = $content

  $headerRegex = [regex]'<header class="site-header">[\s\S]*?</header>'
  $footerRegex = [regex]'<footer class="site-footer">[\s\S]*?</footer>'

  if (-not $headerRegex.IsMatch($content)) {
    throw "Missing <header class='site-header'> in $($f.Name)"
  }
  if (-not $footerRegex.IsMatch($content)) {
    throw "Missing <footer class='site-footer'> in $($f.Name)"
  }

  $footerOnlyMatch = [regex]::Match($script:SharedFooterHtml, '<footer class="site-footer">[\s\S]*?</footer>')
  $footerOnlyHtml = $footerOnlyMatch.Value

  $searchModalMatch = [regex]::Match($script:SharedFooterHtml, '<div class="modal-overlay" id="searchModalOverlay"[\s\S]*')
  $searchModalHtml = $searchModalMatch.Value.Trim()

  $searchModalRegex = [regex]'<div class="modal-overlay" id="searchModalOverlay"[\s\S]*?<div id="searchResults"[^>]*></div>\s*</div>\s*</div>'

  $content = $headerRegex.Replace($orig, { param($m) $script:SharedHeaderHtml.Trim() }, 1)
  $content = $footerRegex.Replace($content, { param($m) $footerOnlyHtml }, 1)
  if ($searchModalRegex.IsMatch($content)) {
    $content = $searchModalRegex.Replace($content, { param($m) $searchModalHtml }, 1)
  }

  if ($content -ne $orig) {
    [System.IO.File]::WriteAllText($f.FullName, $content, $utf8NoBom)
    $updatedHeaderFooterCount++
  }
}
Write-Output "Updated header + 5-column footer across $updatedHeaderFooterCount existing HTML files (total existing: $($existingHtmlFiles.Count))."

# --------------------------------------------------------------------------
# 2. Compact Homepage Discovery Section (Section 08) in index.html
# --------------------------------------------------------------------------
$indexPath = Join-Path $repoRoot "index.html"
$indexHtml = [System.IO.File]::ReadAllText($indexPath)

$homeDiscoveryBlock = @'
  <!-- =========================================================================
       COMPACT BUSINESS SOFTWARE DISCOVERY SECTION
       ========================================================================= -->
  <section class="bs-home-discovery" id="business-software-discovery">
    <div class="container" style="max-width: 1180px;">
      <div class="bs-home-card">
        <div class="bs-home-header">
          <div style="max-width: 680px;">
            <div class="bs-home-kicker">Post-Formation Operations &amp; Software</div>
            <h2 style="font-size: clamp(1.5rem, 2.8vw, 1.95rem); color: #12304A; margin: 0 0 0.45rem 0; font-weight: 800; font-family: var(--font-heading);">
              Your LLC is formed. What&rsquo;s next?
            </h2>
            <p style="font-size: 0.96rem; color: #475569; margin: 0; line-height: 1.55;">
              Explore practical software and resources to help you manage your finances, customers, projects and day-to-day business operations.
            </p>
          </div>
          <a href="business-software.html" class="ls-btn ls-btn--emerald" style="padding: 0.72rem 1.45rem; font-size: 0.92rem; white-space: nowrap;">
            Explore Business Software &rarr;
          </a>
        </div>

        <div class="bs-home-grid">
          <a href="accounting-bookkeeping-software.html" class="bs-home-mini-card">
            <div>
              <div class="bs-home-mini-icon" aria-hidden="true">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#0E7490" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2v20l2-1 2 1 2-1 2 1 2-1 2 1 2-1 2 1V2l-2 1-2-1-2 1-2-1-2 1-2-1-2 1Z"/><path d="M8 7h8"/><path d="M8 11h8"/><path d="M8 15h5"/></svg>
              </div>
              <h3>Accounting</h3>
              <p>Separate business books, bank feeds, expenses, and tax-ready reports.</p>
            </div>
          </a>

          <a href="invoicing-payments-software.html" class="bs-home-mini-card">
            <div>
              <div class="bs-home-mini-icon" aria-hidden="true">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#0E7490" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" x2="22" y1="10" y2="10"/></svg>
              </div>
              <h3>Invoicing</h3>
              <p>Send itemized invoices, recurring retainers, and ACH or card links.</p>
            </div>
          </a>

          <a href="crm-sales-software.html" class="bs-home-mini-card">
            <div>
              <div class="bs-home-mini-icon" aria-hidden="true">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#0E7490" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
              </div>
              <h3>Customer Management</h3>
              <p>Organize leads, client history, pipelines, and follow-up tasks.</p>
            </div>
          </a>

          <a href="software-planning-hub.html" class="bs-home-mini-card">
            <div>
              <div class="bs-home-mini-icon" aria-hidden="true">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#0E7490" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="7" height="7" x="3" y="3" rx="1"/><rect width="7" height="7" x="14" y="3" rx="1"/><rect width="7" height="7" x="14" y="14" rx="1"/><rect width="7" height="7" x="3" y="14" rx="1"/></svg>
              </div>
              <h3>More Business Tools</h3>
              <p>Projects, websites, email automation, e-signatures, and stack planners.</p>
            </div>
          </a>
        </div>
      </div>
    </div>
  </section>

'@

$ctaMarker = '  <!-- =========================================================================' + "`r`n" + '       13. SIMPLE & ELEGANT FINAL CTA SECTION'
if ($indexHtml -notmatch 'id="business-software-discovery"') {
  if ($indexHtml.Contains($ctaMarker)) {
    $indexHtml = $indexHtml.Replace($ctaMarker, $homeDiscoveryBlock + $ctaMarker)
  } elseif ($indexHtml -match '<section class="section-padding" id="cta-section"') {
    $indexHtml = $indexHtml.Replace('<section class="section-padding" id="cta-section"', $homeDiscoveryBlock + '<section class="section-padding" id="cta-section"')
  } else {
    throw "Could not find #cta-section anchor in index.html"
  }
  [System.IO.File]::WriteAllText($indexPath, $indexHtml, $utf8NoBom)
  Write-Output "Added compact Business Software discovery section to index.html"
}

# --------------------------------------------------------------------------
# 3. Tools Directory Integration in tools.html
# --------------------------------------------------------------------------
$toolsPath = Join-Path $repoRoot "tools.html"
$toolsHtml = [System.IO.File]::ReadAllText($toolsPath)

$newToolsBlock = @'
  <!-- SECTION 1B: BUSINESS SOFTWARE & OPERATIONS PLANNING TOOLS -->
  <div id="business-software-tools-section" style="grid-column: 1 / -1; margin-top: 2rem;">
    <h2 style="margin-bottom: 0.45rem;">Business Software &amp; Operations Tools &mdash; Free</h2>
    <p style="color: #475569; font-size: 0.95rem; margin-bottom: 1.25rem;">
      Once your LLC is formed, use these deterministic planning tools to shortlist appropriate software, calculate realistic monthly and first-year SaaS costs, and organize operational rollout without an account. Also explore our full <a href="business-software.html" style="color:#0E7490; font-weight:700;">Business Software Hub</a>.
    </p>
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(290px, 1fr)); gap: 1.25rem;">
      <div class="tool-hero-card">
        <span class="tool-card-live-badge">LIVE</span>
        <div>
          <div class="tool-card-title">Business Software Finder</div>
          <div class="tool-card-desc">
            Answer 6 questions about your business type, team size, stage, and monthly budget to get tailored, rule-based software category and verified tool suggestions.
          </div>
          <div class="tool-tags-flex">
            <span class="tool-tag-pill">6-step wizard</span>
            <span class="tool-tag-pill">Free-only mode</span>
            <span class="tool-tag-pill">No signup</span>
          </div>
        </div>
        <a href="business-software-finder.html" class="tool-cta-btn">Use the Tool &rarr;</a>
      </div>

      <div class="tool-hero-card">
        <span class="tool-card-live-badge">LIVE</span>
        <div>
          <div class="tool-card-title">Business Software Cost Calculator</div>
          <div class="tool-card-desc">
            Add monthly, annual, per-seat, flat-rate, and one-time software expenses to compare Year 1 cash outlay vs. ongoing annual SaaS spend by category.
          </div>
          <div class="tool-tags-flex">
            <span class="tool-tag-pill">Per-seat &amp; flat</span>
            <span class="tool-tag-pill">Budget tracker</span>
            <span class="tool-tag-pill">Print-ready</span>
          </div>
        </div>
        <a href="business-software-cost-calculator.html" class="tool-cta-btn">Use the Tool &rarr;</a>
      </div>

      <div class="tool-hero-card">
        <span class="tool-card-live-badge">LIVE</span>
        <div>
          <div class="tool-card-title">Business Software Setup Checklist</div>
          <div class="tool-card-desc">
            Track 39 recommended operational tasks across finance, bookkeeping, invoicing, CRM, documents, security/MFA, and subscription reviews.
          </div>
          <div class="tool-tags-flex">
            <span class="tool-tag-pill">10 categories</span>
            <span class="tool-tag-pill">Local device save</span>
            <span class="tool-tag-pill">Print-ready</span>
          </div>
        </div>
        <a href="business-software-checklist.html" class="tool-cta-btn">Use the Tool &rarr;</a>
      </div>
    </div>
  </div>
'@

if ($toolsHtml -notmatch 'id="business-software-tools-section"') {
  if ($toolsHtml -match '(</section>)(\s+<!-- =+\s+SECTION 2: WHY THESE TOOLS MATTER BEFORE YOU FILE)') {
    $toolsHtml = [regex]::Replace($toolsHtml, '(</section>)(\s+<!-- =+\s+SECTION 2: WHY THESE TOOLS MATTER BEFORE YOU FILE)', "$newToolsBlock`r`n`$1`$2", 1)
    [System.IO.File]::WriteAllText($toolsPath, $toolsHtml, $utf8NoBom)
    Write-Output "Added 3 interactive tools to tools.html"
  } else {
    throw "Could not find Section 2 anchor in tools.html"
  }
}

# --------------------------------------------------------------------------
# 4. Contextual Internal Linking (non-intrusive educational callouts)
# --------------------------------------------------------------------------
function Add-ContextualNoteBeforeMarker {
  param([string]$FileName, [string]$MarkerRegex, [string]$BlockId, [string]$HtmlBlock)
  $p = Join-Path $repoRoot $FileName
  $txt = [System.IO.File]::ReadAllText($p)
  if ($txt -match [regex]::Escape($BlockId)) { return }
  if (-not ($txt -match $MarkerRegex)) {
    Write-Warning "Marker not found in $FileName"
    return
  }
  $txt = [regex]::Replace($txt, $MarkerRegex, { param($m) $HtmlBlock + "`r`n" + $m.Value }, 1)
  [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
  Write-Output "Added contextual links to $FileName"
}

Add-ContextualNoteBeforeMarker -FileName "ein-guide.html" `
  -MarkerRegex '<!-- Primary Sources Box' `
  -BlockId "id=`"ein-next-software`"" `
  -HtmlBlock @'
      <div id="ein-next-software" class="callout-blue-light" style="margin-top:2rem;">
        <strong>Next Operational Steps After Getting Your EIN:</strong> With your EIN and <a href="best-business-bank-accounts.html">business bank account</a> active, organize bookkeeping and invoicing cleanly using our <a href="how-to-set-up-accounting-for-an-llc.html">How to Set Up Accounting for an LLC</a> guide, <a href="how-to-create-professional-business-invoices.html">Business Invoicing Basics</a>, or the interactive <a href="business-software-checklist.html">Business Software Setup Checklist</a>.
      </div>
'@

Add-ContextualNoteBeforeMarker -FileName "best-business-bank-accounts.html" `
  -MarkerRegex '<!-- Primary Sources Box' `
  -BlockId "id=`"banking-next-software`"" `
  -HtmlBlock @'
      <div id="banking-next-software" class="callout-blue-light" style="margin-top:1.75rem;">
        <strong>Connect Banking With Clean Bookkeeping:</strong> Dedicated LLC banking works best when paired with organized transaction records. Explore <a href="accounting-bookkeeping-software.html">Accounting &amp; Bookkeeping Software</a>, <a href="expense-tracking-software-for-llcs.html">Expense Tracking for LLC Owners</a>, or calculate software costs with the <a href="business-software-cost-calculator.html">Software Cost Calculator</a>.
      </div>
'@

# Contextual link in business-setup.html (after Primary Sources Box check)
$bsPath = Join-Path $repoRoot "business-setup.html"
$bsTxt = [System.IO.File]::ReadAllText($bsPath)
if ($bsTxt -notmatch 'id="setup-next-software"') {
  if ($bsTxt -match '<!-- Primary Sources Box') {
    $bsTxt = [regex]::Replace($bsTxt, '<!-- Primary Sources Box', @'
      <div id="setup-next-software" class="callout-blue-light" style="margin-top:1.75rem;">
        <strong>Next Stage &mdash; Software &amp; Day-to-Day Operations:</strong> Once your EIN, Operating Agreement, and business bank account are ready, visit the <a href="business-software.html">Business Software Hub</a>, review <a href="essential-software-for-new-llcs.html">Essential Software for Newly Formed LLCs</a>, or match tools to your workflow using the <a href="business-software-finder.html">Business Software Finder</a>.
      </div>

<!-- Primary Sources Box
'@, 1)
    [System.IO.File]::WriteAllText($bsPath, $bsTxt, $utf8NoBom)
    Write-Output "Added contextual links to business-setup.html"
  }
}

# --------------------------------------------------------------------------
# 5. Legal & Editorial Methodology Consistency
# --------------------------------------------------------------------------
$ppPath = Join-Path $repoRoot "privacy-policy.html"
$ppTxt = [System.IO.File]::ReadAllText($ppPath)
if ($ppTxt -notmatch 'llcprimer_sw_checklist_v1') {
  $ppTxt = $ppTxt.Replace(
    'You can control or block cookies at any time through your browser settings.</p>',
    'You can control or block cookies at any time through your browser settings. Additionally, interactive tools such as our Business Software Setup Checklist store optional task-completion state locally inside your own browser&rsquo;s <code>localStorage</code> (key: <code>llcprimer_sw_checklist_v1</code>) so your checklist remains intact on reload; this local state stays strictly on your device and is never transmitted to LLCPrimer servers.</p>'
  )
  [System.IO.File]::WriteAllText($ppPath, $ppTxt, $utf8NoBom)
  Write-Output "Updated privacy-policy.html for localStorage transparency"
}

$hwrPath = Join-Path $repoRoot "how-we-review.html"
$hwrTxt = [System.IO.File]::ReadAllText($hwrPath)
if ($hwrTxt -notmatch 'Business Software Research Methodology') {
  $swMethodHtml = @'
      <h2>Business Software Research Methodology</h2>
      <p>For software guides, reviews, comparisons, and planning tools across our <a href="business-software.html">Business Software Hub</a>, LLCPrimer evaluates software products using primary vendor pricing pages, official help-center documentation, plan-limit disclosures, and verified product terms. We distinguish documented product facts (such as published tier pricing, free-plan caps, seat minimums, and integration lists) from our independent editorial suitability guidance, and clearly flag pricing or terms that depend on billing frequency, third-party add-ons, or custom enterprise quotes. We do not claim hands-on product testing where only documentation and official pricing research were performed, and we include free or manual alternatives where paid subscriptions are unnecessary.</p>

'@
  $hwrTxt = $hwrTxt.Replace('      <h2>Affiliate Disclosure & Commercial Independence</h2>', $swMethodHtml + '      <h2>Affiliate Disclosure & Commercial Independence</h2>')
  [System.IO.File]::WriteAllText($hwrPath, $hwrTxt, $utf8NoBom)
  Write-Output "Updated how-we-review.html for Software Research Methodology"
}

# --------------------------------------------------------------------------
# 6. Sitemap Update (Preserve all existing URLs + append 73 new canonical URLs)
# --------------------------------------------------------------------------
$smPath = Join-Path $repoRoot "sitemap.xml"
$smTxt = [System.IO.File]::ReadAllText($smPath)
$addedSmCount = 0
$newEntries = New-Object System.Text.StringBuilder

foreach ($p in $allNewPages) {
  $slug = $p.FileName -replace '\.html$', ''
  $locUrl = "https://llcprimer.com/$slug"
  if ($smTxt -notmatch [regex]::Escape("<loc>$locUrl</loc>")) {
    $prio = if ($p.FileName -eq "business-software.html") { "0.9" }
            elseif ($p.FileName -match '^business-software-(finder|cost-calculator|checklist)\.html$' -or $p.SchemaType -eq "WebPage") { "0.8" }
            else { "0.7" }
    [void]$newEntries.AppendLine("  <url>")
    [void]$newEntries.AppendLine("    <loc>$locUrl</loc>")
    [void]$newEntries.AppendLine("    <lastmod>2026-12-13</lastmod>")
    [void]$newEntries.AppendLine("    <changefreq>monthly</changefreq>")
    [void]$newEntries.AppendLine("    <priority>$prio</priority>")
    [void]$newEntries.AppendLine("  </url>")
    $addedSmCount++
  }
}

if ($addedSmCount -gt 0) {
  $smTxt = $smTxt.Replace('</urlset>', $newEntries.ToString() + '</urlset>')
  [System.IO.File]::WriteAllText($smPath, $smTxt, $utf8NoBom)
}
Write-Output "Added $addedSmCount new canonical URLs to sitemap.xml"
