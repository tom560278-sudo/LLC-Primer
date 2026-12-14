$script:ToolPages = @()

# ==========================================================================
# 71. Interactive Tool 1 — Business Software Finder
# ==========================================================================
$script:ToolPages += @{
  FileName = "business-software-finder.html"
  Title = "Business Software Finder for LLC Owners (Free 6-Step Tool) | LLCPrimer"
  MetaDescription = "Answer 6 quick questions about your business type, team size, stage, and monthly budget to get a tailored, non-promotional LLC software recommendation."
  H1 = "Business Software Finder"
  Lead = "Answer six questions about your business model, team size, stage, and budget. Our deterministic rule engine maps verified, non-promotional software options—including `$0 free paths—without requiring an account."
  Breadcrumbs = @(@{Label="Home"; Url="index.html"}, @{Label="Business Software"; Url="business-software.html"}, @{Label="Tools"; Url="tools.html"}, @{Label="Business Software Finder"; Url=""})
  SchemaType = "SoftwareApplication"
  IncludeSoftwareTools = $true
  HeroActionsHtml = '<div class="bs-action-row"><a href="#softwareFinderApp" class="bs-btn-sm bs-btn-sm--primary">Start 6-Step Finder &darr;</a><a href="business-software-cost-calculator.html" class="bs-btn-sm bs-btn-sm--outline">Estimate Costs</a><a href="business-software.html" class="bs-btn-sm bs-btn-sm--outline">Browse All Categories</a></div>'
  BodyHtml = @'
      <div id="softwareFinderApp" class="bs-tool-shell" aria-live="polite">
        <p style="color:#475569; margin:0;">Loading interactive Business Software Finder&hellip;</p>
      </div>
      <noscript>
        <div class="callout-blue-light">
          <strong>JavaScript Required:</strong> Enable JavaScript to run the interactive 6-step Business Software Finder, or explore our <a href="business-software.html">Business Software Hub</a> and <a href="software-planning-hub.html">Software Planning Guides</a> manually.
        </div>
      </noscript>

      <section class="bs-section" style="margin-top:2rem;">
        <h2>How Recommendations Are Determined</h2>
        <p>The Business Software Finder uses transparent, deterministic rules stored locally in your browser—no AI guesswork, no external form tracking, and no commercial ranking bias:</p>
        <ul>
          <li><strong>Your selected operational functions lead:</strong> Tools are matched directly to the operational functions you check (accounting, invoicing, CRM, project management, website, e-commerce, email marketing, documents, or automation).</li>
          <li><strong>Overlapping capabilities are consolidated:</strong> When one tool handles both invoicing and bookkeeping cleanly (such as Wave, Zoho Books, or FreshBooks), the engine flags that overlap so you avoid double-paying.</li>
          <li><strong>Strict free-only budget enforcement:</strong> Choosing <em>Free tools only ($0/mo)</em> limits core recommendations to verified $0 free plans and treats paid upgrades strictly as optional future considerations.</li>
          <li><strong>Team size &amp; seat awareness:</strong> Teams of 2+ see seat-multiplication notes (for example Xero's unlimited users vs. per-seat plans like Pipedrive or monday.com).</li>
        </ul>
      </section>

      <section class="bs-section">
        <h2>Related Planning Resources</h2>
        <ul>
          <li><a href="business-software-cost-calculator.html">Business Software Cost Calculator</a> — Model exact monthly, annual, and Year 1 costs with seat counts.</li>
          <li><a href="business-software-checklist.html">Business Software Setup Checklist</a> — Step-by-step operational rollout and security checklist.</li>
          <li><a href="how-to-choose-business-software.html">How to Choose Business Software</a> — Full selection criteria before signing up for any tool.</li>
        </ul>
      </section>
'@
}

# ==========================================================================
# 72. Interactive Tool 2 — Business Software Cost Calculator
# ==========================================================================
$script:ToolPages += @{
  FileName = "business-software-cost-calculator.html"
  Title = "Business Software Cost Calculator (Monthly, Annual & Year 1) | LLCPrimer"
  MetaDescription = "Calculate monthly equivalent recurring software costs, annual recurring totals, one-time setup expenses, Year 1 vs. Year 2 SaaS spend, and category breakdowns."
  H1 = "Business Software Cost Calculator"
  Lead = "Add, edit, or remove software subscriptions to calculate accurate monthly equivalent recurring costs, annual recurring totals, one-time setup fees, and first-year vs. ongoing SaaS budgets."
  Breadcrumbs = @(@{Label="Home"; Url="index.html"}, @{Label="Business Software"; Url="business-software.html"}, @{Label="Tools"; Url="tools.html"}, @{Label="Software Cost Calculator"; Url=""})
  SchemaType = "SoftwareApplication"
  IncludeSoftwareTools = $true
  HeroActionsHtml = '<div class="bs-action-row"><a href="#softwareCostCalcApp" class="bs-btn-sm bs-btn-sm--primary">Open Cost Calculator &darr;</a><a href="small-business-software-cost-guide.html" class="bs-btn-sm bs-btn-sm--outline">Read Software Cost Guide</a><a href="business-software-finder.html" class="bs-btn-sm bs-btn-sm--outline">Run Software Finder</a></div>'
  BodyHtml = @'
      <div id="softwareCostCalcApp" class="bs-tool-shell" aria-live="polite">
        <p style="color:#475569; margin:0;">Loading Business Software Cost Calculator&hellip;</p>
      </div>
      <noscript>
        <div class="callout-blue-light">
          <strong>JavaScript Required:</strong> Enable JavaScript to calculate software expenses interactively, or review formulas in our <a href="small-business-software-cost-guide.html">Small Business Software Cost Guide</a>.
        </div>
      </noscript>

      <section class="bs-section" style="margin-top:2rem;">
        <h2>Important Calculation Notes &amp; Exclusions</h2>
        <ul>
          <li><strong>Monthly equivalent vs. actual cash flow:</strong> Annual subscriptions are divided by 12 to show monthly equivalent cost, even though the vendor bills the full annual amount upfront in Month 1.</li>
          <li><strong>Flat-rate vs. per-seat discipline:</strong> Flat-rate entries are never multiplied by seat count, and one-time setup fees contribute only to <em>First-Year Cost</em>—never to subsequent annual recurring spend.</li>
          <li><strong>Exclusions:</strong> Sales taxes, card/ACH merchant processing percentages (such as 2.9% + 30&cent; per invoice), payroll employee fees, and custom usage overages are excluded unless you enter them manually.</li>
          <li><strong>Estimates only:</strong> Treat results as planning budgets rather than guaranteed vendor invoices. Verify current pricing directly on each vendor's pricing page.</li>
        </ul>
      </section>

      <section class="bs-section">
        <h2>Compare With LLC Startup Expenses</h2>
        <p>Pair recurring software expenses with state formation filing fees using our <a href="llc-startup-cost-estimator.html">LLC Startup Cost Estimator</a> and <a href="llc-cost-calculator.html">State LLC Cost Calculator</a>.</p>
      </section>
'@
}

# ==========================================================================
# 73. Interactive Tool 3 — Business Software Setup Checklist
# ==========================================================================
$script:ToolPages += @{
  FileName = "business-software-checklist.html"
  Title = "Business Software Setup Checklist (10 Operational Categories) | LLCPrimer"
  MetaDescription = "Interactive 38-step software setup checklist for LLC owners covering financial organization, accounting, invoicing, CRM, documents, security/MFA, and subscriptions."
  H1 = "Business Software Setup Checklist"
  Lead = "Track practical operational setup across 10 categories—from financial separation and invoicing rules to multifactor authentication and subscription audits. Designed as recommended practices, not legal mandates."
  Breadcrumbs = @(@{Label="Home"; Url="index.html"}, @{Label="Business Software"; Url="business-software.html"}, @{Label="Tools"; Url="tools.html"}, @{Label="Software Setup Checklist"; Url=""})
  SchemaType = "SoftwareApplication"
  IncludeSoftwareTools = $true
  HeroActionsHtml = '<div class="bs-action-row"><a href="#softwareChecklistApp" class="bs-btn-sm bs-btn-sm--primary">Open Interactive Checklist &darr;</a><a href="business-software-setup-checklist-guide.html" class="bs-btn-sm bs-btn-sm--outline">Read Setup Guide</a><a href="business-setup.html" class="bs-btn-sm bs-btn-sm--outline">After-Formation Guide</a></div>'
  BodyHtml = @'
      <div class="callout-blue-light">
        <strong>Operational Guidance Notice:</strong> The tasks below represent practical operational recommendations—not universal statutory or legal requirements. Complete state formation, EIN registration, and <a href="business-setup.html">legal/banking separation</a> first, and remember that checklist progress is stored locally in your own browser only (never transmitted to LLCPrimer servers).
      </div>

      <div id="softwareChecklistApp" class="bs-tool-shell" aria-live="polite" style="margin-top:1.25rem;">
        <p style="color:#475569; margin:0;">Loading Interactive Software Setup Checklist&hellip;</p>
      </div>
      <noscript>
        <div class="callout-blue-light">
          <strong>JavaScript Required:</strong> Enable JavaScript to check off items interactively and track progress, or read our full written walkthrough in the <a href="business-software-setup-checklist-guide.html">Business Software Setup Checklist Guide</a>.
        </div>
      </noscript>

      <section class="bs-section" style="margin-top:2rem;">
        <h2>What Happens to Your Checklist Data?</h2>
        <p>Your checked items are saved automatically inside your browser's <code>localStorage</code> (key: <code>llcprimer_sw_checklist_v1</code>) on this device so progress remains intact if you reload. If browser storage is disabled or cleared, the interactive checklist continues working without errors for your current session and never transmits selections over the network. See our <a href="privacy-policy.html">Privacy Policy</a> for details.</p>
      </section>

      <section class="bs-section">
        <h2>Why These 10 Operational Areas Matter After Formation</h2>
        <p>Many LLC owners finish state registration and immediately subscribe to disconnected apps without checking password security, invoice numbering rules, or recurring billing schedules. Working through financial organization, accounting separation, client documentation, security/MFA, and quarterly subscription audits helps prevent duplicated spend and missing year-end tax records—whether you rely on spreadsheets and free tools or paid platforms.</p>
      </section>
'@
}
