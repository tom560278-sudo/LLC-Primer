function Escape-XmlText([string]$s) {
  if ($null -eq $s) { return "" }
  return $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;')
}

function Escape-JsonStr([string]$s) {
  if ($null -eq $s) { return "" }
  return $s.Replace('\', '\\').Replace('"', '\"').Replace("`r", "").Replace("`n", " ")
}

$script:SharedHeaderHtml = @'
  <header class="site-header">
    <div class="container header-container">
      <a href="index.html" class="site-logo" aria-label="LLC Primer Homepage" style="display: flex; align-items: center;">
        <img src="logo.png" alt="LLC Primer Logo" style="height: 56px; width: auto; object-fit: contain;">
      </a>

      <nav class="nav-menu" id="primaryNavMenu" aria-label="Main Navigation">
        <div class="nav-item">
          <a href="start-llc.html" class="nav-link">
            Start an LLC
          </a>
        </div>

        <div class="nav-item">
          <a href="best-llc-services.html" class="nav-link">
            LLC Services
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu">
            <a href="northwest-registered-agent-review.html" class="dropdown-link">Northwest Registered Agent</a>
            <a href="zenbusiness-vs-northwest.html" class="dropdown-link">ZenBusiness vs Northwest</a>
            <a href="best-registered-agent-services.html" class="dropdown-link">Best Registered Agent</a>
            <a href="best-llc-formation-services.html" class="dropdown-link">Best LLC Formation Services</a>
          </div>
        </div>

        <div class="nav-item">
          <a href="llc-guide.html" class="nav-link">
            LLC Guides
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu">
            <a href="what-is-an-llc.html" class="dropdown-link">What is an LLC</a>
            <a href="best-state-to-form-an-llc.html" class="dropdown-link">Best State for LLC</a>
            <a href="how-much-does-an-llc-cost.html" class="dropdown-link">How Much Does An LLC Cost</a>
            <a href="how-are-llcs-taxed.html" class="dropdown-link">How Are LLCs Taxed</a>
            <a href="operating-agreement.html" class="dropdown-link">LLC Operating Agreement</a>
            <a href="registered-agent-guide.html" class="dropdown-link">Registered Agent Guide</a>
          </div>
        </div>

        <div class="nav-item">
          <a href="business-setup.html" class="nav-link">
            Business Setup
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu">
            <a href="ein-guide.html" class="dropdown-link">Federal EIN (SS-4 Tax ID)</a>
            <a href="best-business-bank-accounts.html" class="dropdown-link">Best Bank Accounts</a>
            <a href="virtual-business-address.html" class="dropdown-link">Virtual Business Address</a>
            <a href="llc-business-insurance.html" class="dropdown-link">LLC Business Insurance</a>
          </div>
        </div>

        <div class="nav-item">
          <a href="business-software.html" class="nav-link">
            Business Software
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu dropdown-menu--wide">
            <div class="dropdown-cols">
              <div>
                <div class="dropdown-col-label">Software Categories</div>
                <a href="accounting-bookkeeping-software.html" class="dropdown-link">Accounting &amp; Bookkeeping</a>
                <a href="invoicing-payments-software.html" class="dropdown-link">Invoicing &amp; Payments</a>
                <a href="crm-sales-software.html" class="dropdown-link">CRM &amp; Sales</a>
                <a href="productivity-project-management-software.html" class="dropdown-link">Productivity &amp; Project Management</a>
                <a href="website-ecommerce-software.html" class="dropdown-link">Website &amp; E-commerce</a>
                <a href="email-marketing-automation-software.html" class="dropdown-link">Email Marketing &amp; Automation</a>
                <a href="documents-contracts-software.html" class="dropdown-link">Documents &amp; Contracts</a>
                <a href="software-planning-hub.html" class="dropdown-link">Software Planning</a>
              </div>
              <div>
                <div class="dropdown-col-label">Planning Tools</div>
                <a href="business-software-finder.html" class="dropdown-link">Business Software Finder</a>
                <a href="business-software-cost-calculator.html" class="dropdown-link">Software Cost Calculator</a>
                <a href="business-software-checklist.html" class="dropdown-link">Software Setup Checklist</a>
                <a href="business-software.html" class="dropdown-link dropdown-link--hub">Explore Business Software Hub &rarr;</a>
              </div>
            </div>
          </div>
        </div>

        <div class="nav-item">
          <a href="tools.html" class="nav-link">
            Tools
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu">
            <a href="llc-cost-calculator.html" class="dropdown-link">LLC Cost Calculator</a>
            <a href="llc-startup-cost-estimator.html" class="dropdown-link">LLC Startup Cost Estimator</a>
            <a href="sos-search.html" class="dropdown-link">Secretary of State Search</a>
            <a href="quiz.html" class="dropdown-link">Business Structure Quiz</a>
            <a href="llc-vs-scorp.html" class="dropdown-link">LLC vs S-Corp Calculator</a>
            <a href="llc-annual-report-tracker.html" class="dropdown-link">Annual Report Tracker</a>
            <a href="business-software-finder.html" class="dropdown-link">Business Software Finder</a>
            <a href="business-software-cost-calculator.html" class="dropdown-link">Software Cost Calculator</a>
            <a href="business-software-checklist.html" class="dropdown-link">Software Setup Checklist</a>
          </div>
        </div>

        <div class="nav-item">
          <a href="non-resident-llc-guide.html" class="nav-link">
            Non-Residents
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="6 9 12 15 18 9"/></svg>
          </a>
          <div class="dropdown-menu">
            <a href="best-state-for-non-us-residents.html" class="dropdown-link">Best State</a>
            <a href="ein-guide-for-non-residents.html" class="dropdown-link">EIN Guide</a>
            <a href="llc-cost-for-non-residents.html" class="dropdown-link">LLC Cost</a>
            <a href="bank-account-for-non-residents.html" class="dropdown-link">Bank Account</a>
          </div>
        </div>
      </nav>

      <div class="header-actions">
        <button class="search-trigger" onclick="openSearchModal()" aria-label="Open Search" title="Search guides and software (Ctrl+K)">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
        </button>
        <a href="quiz.html" class="ls-btn ls-btn--emerald" style="padding: 0.6rem 1.35rem; font-size: 0.875rem; background: var(--color-primary-gradient);">
          Build LLC Plan &rarr;
        </a>
        <button class="mobile-toggle" id="mobileNavToggle" aria-label="Toggle Menu">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="18" x2="21" y2="18"/></svg>
        </button>
      </div>
    </div>
  </header>
'@

$script:SharedFooterHtml = @'
  <footer class="site-footer">
    <div class="container footer-container">
      <div class="footer-grid">
        <div class="footer-col brand-col">
          <a href="index.html" class="footer-logo">
            <img src="logo.png" alt="LLC Primer Logo" style="height: 48px; width: auto; object-fit: contain;">
          </a>
          <p class="footer-tagline">
            LLC Primer provides 2026 state guides, filing fee calculators, and step-by-step resources to help founders form, manage, and maintain an LLC in any U.S. state.
          </p>
          <p class="footer-inquiries" style="margin-top: 1.15rem; font-size: 0.875rem; line-height: 1.5; color: #CBD5E1;">
            <strong style="color: #FFFFFF; font-weight: 700;">General Inquiries:</strong> <a href="mailto:hello@llcprimer.com" style="color: #5EEAD4; text-decoration: underline; font-weight: 700;">hello@llcprimer.com</a>
          </p>
          <div class="footer-social">
            <a href="https://www.linkedin.com/company/llcprimer/" class="footer-social-link" target="_blank" rel="noopener noreferrer" aria-label="LLC Primer on LinkedIn" title="Follow LLC Primer on LinkedIn">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433a2.062 2.062 0 0 1-2.063-2.065 2.064 2.064 0 1 1 2.063 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"/></svg>
              <span>LinkedIn</span>
            </a>
          </div>
        </div>

        <div class="footer-col">
          <h4 class="footer-heading">Popular States</h4>
          <ul class="footer-links">
            <li><a href="how-to-start-llc-in-wyoming.html">Wyoming LLC Guide</a></li>
            <li><a href="how-to-start-llc-in-delaware.html">Delaware LLC Guide</a></li>
            <li><a href="how-to-start-llc-in-florida.html">Florida LLC Guide</a></li>
            <li><a href="how-to-start-llc-in-texas.html">Texas LLC Guide</a></li>
            <li><a href="how-to-start-llc-in-california.html">California LLC Guide</a></li>
          </ul>
        </div>

        <div class="footer-col">
          <h4 class="footer-heading">Free Calculators</h4>
          <ul class="footer-links">
            <li><a href="llc-annual-report-tracker.html">Annual Report Tracker</a></li>
            <li><a href="quiz.html">6-Question Diagnostic Quiz</a></li>
            <li><a href="llc-cost-calculator.html">LLC Cost Calculator</a></li>
            <li><a href="tools.html">All LLC Tools</a></li>
          </ul>
        </div>

        <div class="footer-col">
          <h4 class="footer-heading">Business Software</h4>
          <ul class="footer-links">
            <li><a href="business-software.html">Business Software Hub</a></li>
            <li><a href="business-software.html#software-guides">Software Guides &amp; Reviews</a></li>
            <li><a href="business-software-finder.html">Software Finder</a></li>
            <li><a href="business-software-cost-calculator.html">Software Cost Calculator</a></li>
            <li><a href="business-software-checklist.html">Software Setup Checklist</a></li>
          </ul>
        </div>

        <div class="footer-col">
          <h4 class="footer-heading">Publisher Trust</h4>
          <ul class="footer-links">
            <li><a href="about.html">About LLC Primer</a></li>
            <li><a href="editorial-policy.html">Editorial Policy</a></li>
            <li><a href="how-we-review.html">How We Review</a></li>
            <li><a href="affiliate-disclosure.html">Affiliate Disclosure</a></li>
            <li><a href="contact.html">Contact Us</a></li>
          </ul>
        </div>
      </div>

      <div class="footer-bottom-bar">
        <p class="footer-disclaimer">
          <b>Disclaimer:</b> LLC Primer is an independent informational website, not a law firm or government agency, and is not affiliated with any Secretary of State office. Nothing on this site constitutes legal or tax advice. Always verify current fees, requirements, and forms with your state's official website or a qualified professional. Some links on this site may be affiliate links, which means LLC Primer may earn a commission at no additional cost to you. See our <a href="affiliate-disclosure.html">Affiliate Disclosure</a>.
        </p>
        <div class="footer-copyright">
          &copy; 2026 LLC Primer. All rights reserved. | <a href="privacy-policy.html">Privacy Policy</a> | <a href="terms-of-service.html">Terms of Service</a> | <a href="editorial-policy.html">Editorial Policy</a> | <a href="how-we-review.html">How We Review</a> | <a href="sitemap.xml">Sitemap</a> | <a href="about.html">About</a> | <a href="contact.html">Contact</a>
        </div>
      </div>
    </div>
  </footer>

  <div class="modal-overlay" id="searchModalOverlay" role="dialog" aria-modal="true" aria-labelledby="searchModalTitle">
    <div class="modal-card">
      <button class="modal-close" onclick="closeSearchModal()" aria-label="Close search">&times;</button>
      <h3 id="searchModalTitle" style="color: #FFFFFF; margin-bottom: 1rem;">Search LLC Guides, Software &amp; Tools</h3>
      <input type="text" id="searchInput" placeholder="Search state, LLC topic, software, or tool (e.g. Wyoming, QuickBooks, CRM)..." class="state-select-box" style="margin-bottom: 1rem;" aria-label="Search LLC guides, business software, and tools" autocomplete="off">
      <div id="searchResults" style="max-height: 290px; overflow-y: auto;"></div>
    </div>
  </div>
'@

function Build-SoftwarePageHtml {
  param(
    [Parameter(Mandatory=$true)][string]$FileName,
    [Parameter(Mandatory=$true)][string]$Title,
    [Parameter(Mandatory=$true)][string]$MetaDescription,
    [Parameter(Mandatory=$true)][string]$H1,
    [Parameter(Mandatory=$true)][string]$Lead,
    [Parameter(Mandatory=$true)][array]$Breadcrumbs, # array of @{ Label=""; Url="" }
    [Parameter(Mandatory=$true)][string]$BodyHtml,
    [string]$SchemaType = "Article", # Article | WebPage | SoftwareApplication
    [bool]$IncludeSoftwareTools = $false,
    [bool]$IncludeDisclosure = $true,
    [string]$HeroActionsHtml = ""
  )

  $slug = $FileName -replace '\.html$', ''
  $canonicalUrl = "https://llcprimer.com/$slug"

  $crumbHtmlParts = @()
  $crumbLdItems = @()
  $pos = 1
  foreach ($c in $Breadcrumbs) {
    if ($c.Url) {
      $cUrlSlug = ($c.Url -replace '\.html$', '')
      $fullUrl = if ($cUrlSlug -eq "index") { "https://llcprimer.com/" } else { "https://llcprimer.com/$cUrlSlug" }
      $crumbHtmlParts += "<a href=`"$($c.Url)`">$(Escape-XmlText $c.Label)</a>"
      $crumbLdItems += "{`"@type`":`"ListItem`",`"position`":$pos,`"name`":`"$(Escape-JsonStr $c.Label)`",`"item`":`"$fullUrl`"}"
    } else {
      $crumbHtmlParts += "<span aria-current=`"page`" style=`"color:#12304A;font-weight:600;`">$(Escape-XmlText $c.Label)</span>"
      $crumbLdItems += "{`"@type`":`"ListItem`",`"position`":$pos,`"name`":`"$(Escape-JsonStr $c.Label)`",`"item`":`"$canonicalUrl`"}"
    }
    $pos++
  }
  $breadcrumbHtml = $crumbHtmlParts -join ' <span aria-hidden="true">/</span> '
  $breadcrumbJson = "[" + ($crumbLdItems -join ",") + "]"

  $mainSchemaJson = if ($SchemaType -eq "SoftwareApplication") {
    @"
{
  "@context": "https://schema.org",
  "@type": "WebApplication",
  "name": "$(Escape-JsonStr $H1)",
  "url": "$canonicalUrl",
  "description": "$(Escape-JsonStr $MetaDescription)",
  "applicationCategory": "BusinessApplication",
  "operatingSystem": "Web Browser",
  "offers": { "@type": "Offer", "price": "0", "priceCurrency": "USD" },
  "publisher": {
    "@type": "Organization",
    "name": "LLCPrimer",
    "url": "https://llcprimer.com",
    "email": "hello@llcprimer.com"
  }
}
"@
  } elseif ($SchemaType -eq "WebPage") {
    @"
{
  "@context": "https://schema.org",
  "@type": "CollectionPage",
  "name": "$(Escape-JsonStr $H1)",
  "url": "$canonicalUrl",
  "description": "$(Escape-JsonStr $MetaDescription)",
  "publisher": {
    "@type": "Organization",
    "name": "LLCPrimer",
    "url": "https://llcprimer.com"
  }
}
"@
  } else {
    @"
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "$(Escape-JsonStr $H1)",
  "description": "$(Escape-JsonStr $MetaDescription)",
  "mainEntityOfPage": "$canonicalUrl",
  "datePublished": "2026-12-13",
  "dateModified": "2026-12-13",
  "author": { "@type": "Organization", "name": "LLCPrimer" },
  "publisher": {
    "@type": "Organization",
    "name": "LLCPrimer",
    "url": "https://llcprimer.com"
  }
}
"@
  }

  $disclosureHtml = if ($IncludeDisclosure) {
    '<div class="affiliate-top-disclosure"><strong>Editorial &amp; Commercial Disclosure:</strong> LLCPrimer is an independent educational publisher. We do not accept payment to alter factual pricing or limitations. Where commercial relationships exist or are introduced, they are disclosed transparently. See our <a href="how-we-review.html" style="color:#0E7490; font-weight:700; text-decoration:underline;">Software Research Methodology</a> and <a href="affiliate-disclosure.html" style="color:#0E7490; font-weight:700; text-decoration:underline;">Affiliate Disclosure</a>.</div>'
  } else { "" }

  $extraScripts = if ($IncludeSoftwareTools) {
    "  <script src=`"software-data.js`"></script>`n  <script src=`"software-tools.js`"></script>"
  } else { "" }

  return @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=2.0">
  <title>$(Escape-XmlText $Title)</title>
  <meta name="description" content="$(Escape-XmlText $MetaDescription)">
  <meta name="author" content="LLCPrimer">
  <meta name="robots" content="index, follow">
  <link rel="canonical" href="$canonicalUrl">
  <link rel="sitemap" type="application/xml" title="Sitemap" href="/sitemap.xml">
  <meta property="og:title" content="$(Escape-XmlText $Title)">
  <meta property="og:description" content="$(Escape-XmlText $MetaDescription)">
  <meta property="og:type" content="$(if ($SchemaType -eq 'Article') { 'article' } else { 'website' })">
  <meta property="og:url" content="$canonicalUrl">
  <meta property="og:site_name" content="LLCPrimer">
  <meta name="twitter:card" content="summary">
  <meta name="twitter:title" content="$(Escape-XmlText $Title)">
  <meta name="twitter:description" content="$(Escape-XmlText $MetaDescription)">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800;900&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="styles.css">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": $breadcrumbJson
  }
  </script>
  <script type="application/ld+json">
  $mainSchemaJson
  </script>
</head>
<body>
$script:SharedHeaderHtml

  <section class="bs-page-hero">
    <div class="guide-content-container" style="padding-bottom: 0;">
      <nav class="bs-breadcrumb" aria-label="Breadcrumb">
        $breadcrumbHtml
      </nav>
      <h1 class="bs-hero-title">$(Escape-XmlText $H1)</h1>
      <p class="bs-hero-lead">$(Escape-XmlText $Lead)</p>
      $HeroActionsHtml
      <div class="bs-meta-strip">
        <span><strong>Editorial Attribution:</strong> LLCPrimer</span>
        <span><strong>Factually Verified:</strong> December 13, 2026</span>
        <span><strong>Methodology:</strong> <a href="how-we-review.html" style="color:#0E7490; font-weight:700;">How We Research Software</a></span>
      </div>
      $disclosureHtml
    </div>
  </section>

  <main class="guide-article">
    <div class="guide-content-container" style="padding-top: 1.5rem;">
$BodyHtml
    </div>
  </main>

$script:SharedFooterHtml
$extraScripts
  <script src="app.js"></script>
</body>
</html>
"@
}
