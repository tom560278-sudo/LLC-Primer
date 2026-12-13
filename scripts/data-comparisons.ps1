$script:ComparisonPages = @()

function New-ComparisonPage {
  param(
    [string]$FileName, [string]$Title, [string]$MetaDescription, [string]$H1, [string]$Lead,
    [string]$CategoryName, [string]$CategoryUrl,
    [string]$ProdAName, [string]$ProdAReview, [string]$ProdAPricing,
    [string]$ProdBName, [string]$ProdBReview, [string]$ProdBPricing,
    [string]$MatrixHtml, [string]$SelectionHtml, [string]$PricingDiffHtml,
    [string]$UseCasesHtml, [string]$LimitationsHtml, [string]$FaqsHtml
  )
  $body = @"
      <div class="callout-blue-light">
        <strong>How We Compare Software:</strong> LLCPrimer evaluates software side by side using published pricing pages, user seat caps, billing frequency options, and documented feature limits verified on <strong>December 13, 2026</strong>. Neither vendor pays for placement or ranking order. See <a href="how-we-review.html">How We Review</a>.
      </div>

      <h2>1. Side-by-Side Comparison Matrix</h2>
      <div class="bs-table-wrap">
        $MatrixHtml
      </div>

      <h2>2. How $ProdAName and $ProdBName Differ in Daily Use</h2>
      $SelectionHtml

      <h2>3. Pricing Model &amp; Scaling Comparison</h2>
      $PricingDiffHtml

      <h2>4. Recommendations by Use Case</h2>
      $UseCasesHtml

      <h2>5. Key Trade-Offs &amp; Limitations</h2>
      $LimitationsHtml

      <h2>6. Frequently Asked Questions</h2>
      <div class="faq-accordion-wrapper">
        $FaqsHtml
      </div>

      <div class="primary-sources-box">
        <div class="primary-src-eyebrow">Official Vendor Pricing &amp; Individual Reviews</div>
        <div class="primary-src-grid">
          <div class="primary-src-item"><a href="$ProdAReview" class="primary-src-link">$ProdAName Full Review</a><p class="primary-src-desc">Complete 2026 feature, limit, and suitability analysis on LLCPrimer.</p></div>
          <div class="primary-src-item"><a href="$ProdBReview" class="primary-src-link">$ProdBName Full Review</a><p class="primary-src-desc">Complete 2026 feature, limit, and suitability analysis on LLCPrimer.</p></div>
          <div class="primary-src-item"><a href="$ProdAPricing" target="_blank" rel="noopener noreferrer" class="primary-src-link">$ProdAName Official Pricing &nearr;</a><p class="primary-src-desc">Verify current regional tiers and promotional terms directly.</p></div>
          <div class="primary-src-item"><a href="$ProdBPricing" target="_blank" rel="noopener noreferrer" class="primary-src-link">$ProdBName Official Pricing &nearr;</a><p class="primary-src-desc">Verify current regional tiers and promotional terms directly.</p></div>
        </div>
      </div>
"@
  return @{
    FileName = $FileName
    Title = $Title
    MetaDescription = $MetaDescription
    H1 = $H1
    Lead = $Lead
    Breadcrumbs = @(@{Label="Home"; Url="index.html"}, @{Label="Business Software"; Url="business-software.html"}, @{Label=$CategoryName; Url=$CategoryUrl}, @{Label=$H1; Url=""})
    BodyHtml = $body
    SchemaType = "Article"
    IncludeSoftwareTools = $false
    HeroActionsHtml = "<div class=`"bs-action-row`"><a href=`"$ProdAReview`" class=`"bs-btn-sm bs-btn-sm--outline`">$ProdAName Review</a><a href=`"$ProdBReview`" class=`"bs-btn-sm bs-btn-sm--outline`">$ProdBName Review</a><a href=`"business-software-cost-calculator.html`" class=`"bs-btn-sm bs-btn-sm--primary`">Compare in Cost Calculator &rarr;</a></div>"
  }
}

# 17. FreshBooks vs QuickBooks Online
$script:ComparisonPages += (New-ComparisonPage `
  -FileName "freshbooks-vs-quickbooks.html" `
  -Title "FreshBooks vs. QuickBooks Online (2026 Comparison) | LLCPrimer" `
  -MetaDescription "Compare FreshBooks vs. QuickBooks Online for LLCs: pricing models, client caps, CPA compatibility, inventory, time tracking, and use-case fit." `
  -H1 "FreshBooks vs. QuickBooks Online" `
  -Lead "FreshBooks prioritizes client-friendly invoicing and time tracking for service LLCs, whereas QuickBooks Online is built around traditional double-entry bookkeeping, CPA collaboration, and inventory." `
  -CategoryName "Accounting & Bookkeeping" -CategoryUrl "accounting-bookkeeping-software.html" `
  -ProdAName "FreshBooks" -ProdAReview "freshbooks-review.html" -ProdAPricing "https://www.freshbooks.com/pricing" `
  -ProdBName "QuickBooks Online" -ProdBReview "quickbooks-online-review.html" -ProdBPricing "https://quickbooks.intuit.com/pricing/" `
  -MatrixHtml '<table class="bs-table"><thead><tr><th>Criterion</th><th>FreshBooks</th><th>QuickBooks Online (US)</th></tr></thead><tbody><tr><td>Primary Focus</td><td>Service billing, time tracking &amp; expenses</td><td>Full general ledger, tax categories &amp; CPA collaboration</td></tr><tr><td>Free Plan</td><td>No permanent free plan</td><td>QuickBooks Free ($0 limited: 1 bank, 2 custom invoices/mo, no CPA)</td></tr><tr><td>Paid Entry Price</td><td>Lite ~$23/mo (~$20.70/mo annual)</td><td>Simple Start $38/mo list (intro promos often 50% off 3 mos)</td></tr><tr><td>Mid-Tier Monthly</td><td>Plus ~$43/mo (~$38.70/mo annual)</td><td>Essentials $85/mo · Plus $140/mo</td></tr><tr><td>User &amp; Client Caps</td><td>1 user included (~$11/mo extra user); 5 clients Lite / 50 Plus</td><td>1–25 users + 2–3 accountant seats; unlimited clients</td></tr><tr><td>Inventory Tracking</td><td>Basic item list only</td><td>Full inventory tracking (Plus $140/mo+)</td></tr><tr><td>Time Tracking</td><td>Built-in across plans</td><td>Essentials+ (advanced via QuickBooks Time add-on)</td></tr><tr><td>CPA Ecosystem</td><td>Exports &amp; accountant invite on Plus+</td><td>U.S. industry standard among CPAs &amp; tax firms</td></tr></tbody></table>' `
  -SelectionHtml '<p>Although both tools handle invoices and expenses, they approach small business finances from opposite directions. <strong>FreshBooks</strong> starts from client work—proposals, hours tracked, retainers, and fast invoice links—and tucks formal double-entry accounting reports underneath (on Plus and Premium). <strong>QuickBooks Online</strong> starts from the general ledger and chart of accounts, prioritizing bank reconciliation, vendor bills, inventory, and direct external CPA access.</p>' `
  -PricingDiffHtml '<p>On surface monthly price, FreshBooks Lite (~$23/mo) costs less than QuickBooks Simple Start ($38/mo list). However, FreshBooks enforces client caps—5 billable clients on Lite and 50 on Plus—so a solo consultant serving 12 active clients must step up to Plus (~$43/mo), which narrows the gap with QuickBooks Simple Start. Meanwhile, QuickBooks Online includes 2 free accountant seats on Simple Start ($38/mo) and places no limit on billable clients, though stepping up to Essentials ($85/mo) or Plus ($140/mo) becomes costly quickly.</p>' `
  -UseCasesHtml '<ul><li><strong>Choose FreshBooks if:</strong> You run a freelance, consulting, or service LLC with under 50 active clients, bill by project or hour, and want invoicing and time tracking in one simple tool.</li><li><strong>Choose QuickBooks Online if:</strong> Your CPA asks for QuickBooks access, you sell physical inventory (Plus tier), or you serve dozens of one-off clients without wanting client-cap ceilings.</li><li><strong>Consider a lower-cost alternative if:</strong> Neither budget fits yet—<a href="zoho-books-review.html">Zoho Books Free</a> (under $50K revenue) and Wave Starter ($0) let new LLCs stay lean.</li></ul>' `
  -LimitationsHtml '<ul><li>FreshBooks charges roughly $11/month per extra team member and caps clients below Premium (~$70/mo).</li><li>QuickBooks Online promotional 50%-off offers expire after 3 months, jumping renewals to $38–$340/month list prices.</li></ul>' `
  -FaqsHtml '<details class="faq-accordion-item"><summary class="faq-accordion-question"><div class="faq-q-badge-title"><span class="faq-q-badge">1</span><span>Which is easier to learn for a first-time LLC owner?</span></div><svg class="faq-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg></summary><div class="faq-accordion-answer">FreshBooks uses plain client-billing terminology and feels simpler for non-accountants, while QuickBooks Online requires learning standard bookkeeping workflows such as reconciliation and chart-of-accounts mapping.</div></details>'
)

# 18. QuickBooks vs Xero
$script:ComparisonPages += (New-ComparisonPage `
  -FileName "quickbooks-vs-xero.html" `
  -Title "QuickBooks Online vs. Xero (2026 US Comparison) | LLCPrimer" `
  -MetaDescription "Compare QuickBooks Online vs. Xero in the US: per-tier seat limits vs. unlimited users, pricing, Gusto payroll, multi-currency support, and CPA ecosystems." `
  -H1 "QuickBooks Online vs. Xero" `
  -Lead "QuickBooks Online dominates U.S. CPA adoption but caps team users by tier; Xero includes unlimited users on every US plan and excels at bank reconciliation and multi-currency workflows." `
  -CategoryName "Accounting & Bookkeeping" -CategoryUrl "accounting-bookkeeping-software.html" `
  -ProdAName "QuickBooks Online" -ProdAReview "quickbooks-online-review.html" -ProdAPricing "https://quickbooks.intuit.com/pricing/" `
  -ProdBName "Xero" -ProdBReview "xero-review.html" -ProdBPricing "https://www.xero.com/us/pricing-plans/" `
  -MatrixHtml '<table class="bs-table"><thead><tr><th>Criterion</th><th>QuickBooks Online (US)</th><th>Xero (US)</th></tr></thead><tbody><tr><td>User Seat Model</td><td>Capped by tier (1, 3, 5, or 25 users + 2–3 accountants)</td><td>Unlimited users included on all plans</td></tr><tr><td>Free Plan</td><td>QuickBooks Free ($0 limited US)</td><td>No free plan (30-day free trial)</td></tr><tr><td>Entry Paid Price</td><td>Simple Start $38/mo list</td><td>Early $27/mo (capped at 20 invoices &amp; 5 bills/mo)</td></tr><tr><td>Mid-Tier Price</td><td>Essentials $85/mo (3 users) · Plus $140/mo (5 users)</td><td>Growing $59/mo (unlimited invoices/bills &amp; users)</td></tr><tr><td>Top Standard Tier</td><td>Advanced $340/mo</td><td>Established $97/mo (160+ currencies &amp; Projects)</td></tr><tr><td>U.S. Payroll</td><td>QuickBooks Payroll (native paid add-on)</td><td>Xero Payroll via Gusto add-on (~$36–$40+ base)</td></tr><tr><td>Document Capture</td><td>Built-in receipt capture</td><td>Hubdoc included across plans</td></tr><tr><td>Multi-Currency</td><td>Essentials ($85/mo+)</td><td>Established ($97/mo) across 160+ currencies</td></tr></tbody></table>' `
  -SelectionHtml '<p>Both QuickBooks Online and Xero are full double-entry cloud accounting systems. The central architectural difference is <strong>who can log in and how volume is gated</strong>. QuickBooks gates features and user seats together (1 user on Simple Start, 3 on Essentials, 5 on Plus). Xero gives every organization unlimited user seats on every tier, gating transaction volume on Early ($27/mo) and advanced tools on Established ($97/mo).</p>' `
  -PricingDiffHtml '<p>For a 4-person LLC, QuickBooks Plus costs $140/month just to clear the 3-user ceiling of Essentials ($85/mo). Xero Growing costs $59/month regardless of whether 2 or 12 team members and advisors collaborate. Conversely, if a solo owner only needs Simple Start ($38/mo) and relies heavily on a traditional U.S. CPA, QuickBooks avoids retraining your accountant.</p>' `
  -UseCasesHtml '<ul><li><strong>Choose QuickBooks Online if:</strong> Your U.S. tax CPA works exclusively in QuickBooks, you want native Intuit payroll, or you need built-in inventory tracking on Plus.</li><li><strong>Choose Xero if:</strong> You have 4+ team members/partners needing access, operate internationally with multi-currency invoices (Established), or prefer Hubdoc + Gusto integration.</li></ul>' `
  -LimitationsHtml '<ul><li>Xero Early ($27/mo) is capped at 5 bills and 20 invoices/quotes per month—active LLCs quickly need Growing ($59/mo).</li><li>QuickBooks Online standard renewal pricing climbs steeply above Simple Start when adding team seats.</li></ul>' `
  -FaqsHtml '<details class="faq-accordion-item"><summary class="faq-accordion-question"><div class="faq-q-badge-title"><span class="faq-q-badge">1</span><span>Which is cheaper for a 5-person LLC team?</span></div><svg class="faq-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg></summary><div class="faq-accordion-answer">Xero Growing ($59/month) includes unlimited users and unlimited bills/invoices, whereas QuickBooks Online requires the Plus tier ($140/month list price) to support 5 regular users.</div></details>'
)

# 32. HubSpot vs Pipedrive
$script:ComparisonPages += (New-ComparisonPage `
  -FileName "hubspot-vs-pipedrive.html" `
  -Title "HubSpot CRM vs. Pipedrive (2026 Comparison) | LLCPrimer" `
  -MetaDescription "Compare HubSpot CRM vs. Pipedrive for small businesses: free tier vs. trial, per-seat scaling, automation upgrade cliffs, and sales pipeline clarity." `
  -H1 "HubSpot CRM vs. Pipedrive" `
  -Lead "HubSpot CRM offers a broad free entry ecosystem for 1–2 users, while Pipedrive focuses strictly on fast visual deal pipelines with predictable mid-tier per-seat pricing." `
  -CategoryName "CRM & Sales" -CategoryUrl "crm-sales-software.html" `
  -ProdAName "HubSpot CRM" -ProdAReview "hubspot-crm-review.html" -ProdAPricing "https://www.hubspot.com/pricing/crm" `
  -ProdBName "Pipedrive" -ProdBReview "pipedrive-review.html" -ProdBPricing "https://www.pipedrive.com/en/pricing" `
  -MatrixHtml '<table class="bs-table"><thead><tr><th>Criterion</th><th>HubSpot CRM</th><th>Pipedrive</th></tr></thead><tbody><tr><td>Free Plan</td><td>Free CRM ($0 up to 2 users, HubSpot branding)</td><td>No permanent free plan (14-day trial)</td></tr><tr><td>Entry Paid Tier</td><td>Starter ~$7–$20/seat/mo</td><td>Lite ~$14/seat/mo annual (~$24 monthly)</td></tr><tr><td>Mid-Tier Automation</td><td>Professional ~$90/seat/mo + ~$1,500+ onboarding</td><td>Growth ~$24–$39/seat/mo annual (no mandatory fee)</td></tr><tr><td>Core Strength</td><td>All-in-one CRM, forms, email marketing &amp; service desk</td><td>Focused visual sales pipeline &amp; activity discipline</td></tr><tr><td>Email Sync</td><td>Included on Free/Starter</td><td>Starts on Growth (excluded on Lite)</td></tr><tr><td>Onboarding Fees</td><td>Mandatory $1,500–$3,000+ on Professional tiers</td><td>None</td></tr></tbody></table>' `
  -SelectionHtml '<p>HubSpot is built as a connected growth platform spanning marketing forms, sales pipelines, and customer support. Pipedrive is built purely as a deal-execution engine for sales pipelines and follow-up tasks. Solo founders testing CRM often start with HubSpot Free, whereas sales-driven teams of 3–10 reps often switch to Pipedrive when they need workflow automation without paying HubSpot Professional prices.</p>' `
  -PricingDiffHtml '<p>For 1–2 people on a $0 budget, HubSpot wins automatically because Pipedrive has no free plan. However, at 5 users needing workflow automation and email sequences, HubSpot Sales Professional jumps to roughly $90+/seat/month plus a mandatory onboarding fee—whereas Pipedrive Growth costs roughly $24–$39/seat/month annually with no mandatory onboarding fee.</p>' `
  -UseCasesHtml '<ul><li><strong>Choose HubSpot CRM if:</strong> You have 1–2 users wanting $0 CRM + basic web forms, or plan to unify marketing, sales, and service under one vendor long term.</li><li><strong>Choose Pipedrive if:</strong> Your primary need is closing B2B deals through visual pipeline stages and automated follow-ups at predictable per-seat rates.</li></ul>' `
  -LimitationsHtml '<ul><li>HubSpot Free caps users at 2 and displays HubSpot branding; stepping up to Professional triggers steep seat and onboarding costs.</li><li>Pipedrive Lite lacks two-way email sync and workflow automations, and add-ons like Campaigns/LeadBooster cost extra.</li></ul>' `
  -FaqsHtml '<details class="faq-accordion-item"><summary class="faq-accordion-question"><div class="faq-q-badge-title"><span class="faq-q-badge">1</span><span>Why do small teams leave HubSpot Starter for Pipedrive?</span></div><svg class="faq-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg></summary><div class="faq-accordion-answer">HubSpot&rsquo;s jump from Starter to Professional introduces high per-seat pricing (~$90+/seat/mo) and mandatory onboarding fees, whereas Pipedrive Growth includes email sync and pipeline automation at mid-tier pricing.</div></details>'
)

# 40. ClickUp vs monday.com
$script:ComparisonPages += (New-ComparisonPage `
  -FileName "clickup-vs-monday.html" `
  -Title "ClickUp vs. monday.com (2026 Comparison) | LLCPrimer" `
  -MetaDescription "Compare ClickUp vs. monday.com for LLCs and small agencies: 1-seat flexibility vs. 3-seat minimum, free limits, views, docs, and ease of adoption." `
  -H1 "ClickUp vs. monday.com" `
  -Lead "ClickUp packs tasks, docs, and flexible views into a solo-friendly Free Forever and 1-seat-friendly Core plan; monday.com offers fast visual team adoption but enforces a 3-seat minimum on paid tiers." `
  -CategoryName "Productivity & Project Management" -CategoryUrl "productivity-project-management-software.html" `
  -ProdAName "ClickUp" -ProdAReview "clickup-review.html" -ProdAPricing "https://clickup.com/pricing" `
  -ProdBName "monday.com" -ProdBReview "monday-com-review.html" -ProdBPricing "https://monday.com/pricing" `
  -MatrixHtml '<table class="bs-table"><thead><tr><th>Criterion</th><th>ClickUp</th><th>monday.com (Work Management)</th></tr></thead><tbody><tr><td>Free Plan</td><td>Free Forever ($0, unlimited tasks, ~60–100 MB storage)</td><td>Free ($0, max 2 seats, max 3 boards, 500 MB)</td></tr><tr><td>Paid Minimum Seats</td><td>1 seat (pay per actual user)</td><td>3-seat minimum (plus seat buckets)</td></tr><tr><td>Entry Paid Price</td><td>Core $9/user/mo annual ($12 monthly)</td><td>Basic $9/seat/mo annual ($27/mo min) · no automations</td></tr><tr><td>Mid-Tier Automation</td><td>Business $17/user/mo annual ($25 monthly)</td><td>Standard $12/seat/mo annual ($36/mo min) · Pro $19 ($57/mo min)</td></tr><tr><td>Built-In Docs / Wikis</td><td>ClickUp Docs included deeply alongside tasks</td><td>Workdocs included (3 docs max on Free)</td></tr><tr><td>Learning Curve</td><td>Higher (many menus and customization layers)</td><td>Lower (clean visual color-coded boards)</td></tr></tbody></table>' `
  -SelectionHtml '<p>ClickUp behaves like an operations Swiss Army knife: hierarchical Spaces, Folders, Lists, Subtasks, Docs, and Dashboards live in one workspace. monday.com behaves like a highly polished visual board system where non-technical teammates understand project status within minutes.</p>' `
  -PricingDiffHtml '<p>For 1 or 2 paid users, ClickUp Core ($9–$18/month total for 1–2 users billed annually) is dramatically cheaper than monday.com Standard ($36/month minimum for 3 seats billed annually). Once a team hits 5 or 10 seats, per-seat costs become much closer, and the choice turns on workflow clarity vs. deep customization.</p>' `
  -UseCasesHtml '<ul><li><strong>Choose ClickUp if:</strong> You are a solo founder, 2-person LLC, or agency wanting unlimited boards/docs without a 3-seat minimum.</li><li><strong>Choose monday.com if:</strong> You have 3+ team members who resist complex software and thrive on visual status boards and simple no-code automations.</li></ul>' `
  -LimitationsHtml '<ul><li>ClickUp Free caps workspace file storage around 60–100 MB, and heavy feature customization requires disciplined setup.</li><li>monday.com Basic excludes automations, integrations, and Timeline/Gantt views, and paid seat buckets can waste budget.</li></ul>' `
  -FaqsHtml '<details class="faq-accordion-item"><summary class="faq-accordion-question"><div class="faq-q-badge-title"><span class="faq-q-badge">1</span><span>Which has the better free plan for a solo LLC owner?</span></div><svg class="faq-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg></summary><div class="faq-accordion-answer">ClickUp Free Forever includes unlimited tasks, docs, and multiple views, whereas monday.com Free restricts you to 3 boards.</div></details>'
)

# 48. Shopify vs Wix
$script:ComparisonPages += (New-ComparisonPage `
  -FileName "shopify-vs-wix.html" `
  -Title "Shopify vs. Wix for E-commerce (2026 Comparison) | LLCPrimer" `
  -MetaDescription "Compare Shopify vs. Wix for LLC online stores: subscription costs, gateway fees, inventory shipping tools, and service + booking flexibility." `
  -H1 "Shopify vs. Wix for E-commerce" `
  -Lead "Shopify is built for scaling physical and multichannel e-commerce operations; Wix is built for flexible service, booking, and small-catalog websites at lower entry complexity." `
  -CategoryName "Website & E-commerce" -CategoryUrl "website-ecommerce-software.html" `
  -ProdAName "Shopify" -ProdAReview "shopify-review.html" -ProdAPricing "https://www.shopify.com/pricing" `
  -ProdBName "Wix" -ProdBReview "wix-review.html" -ProdBPricing "https://www.wix.com/plans" `
  -MatrixHtml '<table class="bs-table"><thead><tr><th>Criterion</th><th>Shopify</th><th>Wix</th></tr></thead><tbody><tr><td>Core Specialty</td><td>Dedicated online retail, shipping &amp; inventory</td><td>All-purpose visual websites, bookings &amp; light stores</td></tr><tr><td>Free Plan</td><td>No free plan (short trial + promo)</td><td>Free subdomain (no payments/custom domain)</td></tr><tr><td>Store-Ready Entry Price</td><td>Basic $29/mo annual ($39 monthly)</td><td>Core ~$29/mo annual (~$36 monthly) · Light lacks payments</td></tr><tr><td>Growth Tier</td><td>Grow $79/mo annual ($105 monthly)</td><td>Business ~$39/mo annual (~$46 monthly)</td></tr><tr><td>Gateway Penalty</td><td>+0.6%–2% extra if skipping Shopify Payments</td><td>No extra Wix gateway surcharge beyond processor fees</td></tr><tr><td>Service Scheduling</td><td>Requires third-party booking apps</td><td>Native Wix Bookings built in</td></tr></tbody></table>' `
  -SelectionHtml '<p>Shopify and Wix both start around $29/month (billed annually) for entry e-commerce readiness, yet serve very different businesses. Shopify optimizes checkout conversion, shipping labels, multi-location inventory, and 3PL fulfillment. Wix prioritizes visual layout freedom, service pages, and built-in appointment scheduling alongside a clean small store.</p>' `
  -PricingDiffHtml '<p>While Shopify Basic ($29/mo annual) and Wix Core (~$29/mo annual) share a similar sticker price, Shopify stores frequently add paid apps for reviews, bundles, or subscriptions, plus a 2% extra fee if using an external payment gateway instead of Shopify Payments. Wix Business (~$39/mo annual) costs half of Shopify Grow ($79/mo annual) for small stores needing 100 GB storage and automated tax.</p>' `
  -UseCasesHtml '<ul><li><strong>Choose Shopify if:</strong> Physical or multichannel online retail is your primary business model and you plan to scale SKUs, shipping automation, and marketplaces.</li><li><strong>Choose Wix if:</strong> You run a local business, studio, or service LLC that primarily sells appointments/services with a secondary catalog of products.</li></ul>' `
  -LimitationsHtml '<ul><li>Shopify has no native drag-and-drop free-form page canvas or built-in appointment booking without apps.</li><li>Wix templates cannot be swapped automatically after publishing, and large SKU inventories are harder to manage than in Shopify.</li></ul>' `
  -FaqsHtml '<details class="faq-accordion-item"><summary class="faq-accordion-question"><div class="faq-q-badge-title"><span class="faq-q-badge">1</span><span>Can I start selling products on Wix Light ($17/mo)?</span></div><svg class="faq-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg></summary><div class="faq-accordion-answer">No. Wix Light does not support online payments or e-commerce. You need Wix Core (~$29/mo annual) or Shopify Basic ($29/mo annual) to accept store orders.</div></details>'
)
