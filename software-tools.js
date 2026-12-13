/* ==========================================================================
   LLC PRIMER — BUSINESS SOFTWARE ECOSYSTEM INTERACTIVE ENGINE (2026)
   Powers:
   1. Centralized Software Discovery Directory
   2. Business Software Finder (Deterministic 6-Step Wizard)
   3. Business Software Cost Calculator (Subscription & Budget Planner)
   4. Business Software Setup Checklist (10-Category Operational Tracker)
   ========================================================================== */

(function (global) {
  "use strict";

  function escapeHtml(str) {
    return String(str == null ? "" : str)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  function formatCurrency(num) {
    const val = Number(num) || 0;
    const rounded = Math.round((val + Number.EPSILON) * 100) / 100;
    const isWhole = Math.abs(rounded - Math.round(rounded)) < 0.005;
    return "$" + rounded.toLocaleString("en-US", {
      minimumFractionDigits: isWhole ? 0 : 2,
      maximumFractionDigits: 2
    });
  }

  function getCatalog() {
    const list = typeof softwareData !== "undefined" && Array.isArray(softwareData) ? softwareData : [];
    return list.filter((p) => p && p.publicationStatus === "published");
  }

  /* ========================================================================
     1. SOFTWARE DISCOVERY DIRECTORY
     ======================================================================== */
  function initSoftwareDirectory() {
    const grid = document.getElementById("softwareDirectoryGrid");
    if (!grid) return;

    const catEl = document.getElementById("dirFilterCategory");
    const typeEl = document.getElementById("dirFilterBusinessType");
    const useEl = document.getElementById("dirFilterUseCase");
    const teamEl = document.getElementById("dirFilterTeamSize");
    const freeEl = document.getElementById("dirFilterFreePlan");
    const searchEl = document.getElementById("dirFilterSearch");
    const resetBtn = document.getElementById("dirResetFiltersBtn");
    const countEl = document.getElementById("dirResultCount");

    function render() {
      const catalog = getCatalog();
      const cat = catEl ? catEl.value : "all";
      const bType = typeEl ? typeEl.value : "all";
      const useCase = useEl ? useEl.value : "all";
      const team = teamEl ? teamEl.value : "all";
      const freeOnly = freeEl ? freeEl.value === "free" : false;
      const q = searchEl ? searchEl.value.trim().toLowerCase() : "";

      const filtered = catalog.filter((item) => {
        if (cat !== "all") {
          const matchesCat = item.category === cat || (Array.isArray(item.secondaryCategories) && item.secondaryCategories.includes(cat));
          if (!matchesCat) return false;
        }
        if (bType !== "all" && (!Array.isArray(item.businessTypes) || !item.businessTypes.includes(bType))) return false;
        if (useCase !== "all" && (!Array.isArray(item.useCases) || !item.useCases.includes(useCase))) return false;
        if (team !== "all" && (!Array.isArray(item.teamSizeSuitability) || !item.teamSizeSuitability.includes(team))) return false;
        if (freeOnly && !item.freePlanAvailable) return false;
        if (q) {
          const hay = [
            item.name,
            item.category,
            item.pricingSummary,
            item.editorialAssessment,
            ...(item.verifiedFeatures || [])
          ].join(" ").toLowerCase();
          if (!hay.includes(q)) return false;
        }
        return true;
      });

      if (countEl) {
        countEl.textContent = `Showing ${filtered.length} of ${catalog.length} verified software products`;
      }

      if (filtered.length === 0) {
        grid.innerHTML = `
          <div style="grid-column: 1 / -1; background: #F8FAFC; border: 1px dashed #CBD5E1; border-radius: 14px; padding: 2rem; text-align: center;">
            <h3 style="margin-bottom: 0.5rem; color: #12304A;">No software products match those filters</h3>
            <p style="color: #475569; margin-bottom: 1rem;">Try broadening your category, team size, or free-plan filter to see all researched options.</p>
            <button type="button" class="bs-btn-sm bs-btn-sm--primary" id="dirEmptyResetBtn">Reset All Filters</button>
          </div>
        `;
        const emptyBtn = document.getElementById("dirEmptyResetBtn");
        if (emptyBtn) emptyBtn.addEventListener("click", resetFilters);
        return;
      }

      grid.innerHTML = filtered.map((item) => {
        const freeBadge = item.freePlanAvailable
          ? `<span class="bs-badge">Free Tier Available</span>`
          : `<span class="bs-badge bs-badge--neutral">Paid / Trial</span>`;
        return `
          <article class="bs-card">
            <div>
              <div style="display:flex; justify-content:space-between; align-items:center; gap:0.5rem; flex-wrap:wrap; margin-bottom:0.5rem;">
                <span class="bs-card-kicker">${escapeHtml(item.category)}</span>
                ${freeBadge}
              </div>
              <h3>${escapeHtml(item.name)}</h3>
              <p style="margin-top:0.5rem;">${escapeHtml(item.editorialAssessment)}</p>
              <p style="margin-top:0.65rem; font-size:0.82rem; color:#12304A;"><strong>Pricing:</strong> ${escapeHtml(item.pricingSummary)}</p>
            </div>
            <div style="display:flex; flex-wrap:wrap; gap:0.6rem; align-items:center; justify-content:space-between; padding-top:0.75rem; border-top:1px solid #F1F5F9;">
              <a href="${escapeHtml(item.reviewUrl)}" class="bs-card-link">Read Overview →</a>
              <a href="${escapeHtml(item.officialPricingUrl)}" target="_blank" rel="noopener noreferrer" style="font-size:0.8rem; font-weight:600; color:#475569;">Official Pricing ↗</a>
            </div>
          </article>
        `;
      }).join("");
    }

    function resetFilters() {
      if (catEl) catEl.value = "all";
      if (typeEl) typeEl.value = "all";
      if (useEl) useEl.value = "all";
      if (teamEl) teamEl.value = "all";
      if (freeEl) freeEl.value = "all";
      if (searchEl) searchEl.value = "";
      render();
    }

    [catEl, typeEl, useEl, teamEl, freeEl].forEach((el) => {
      if (el) el.addEventListener("change", render);
    });
    if (searchEl) searchEl.addEventListener("input", render);
    if (resetBtn) resetBtn.addEventListener("click", resetFilters);

    render();
  }

  /* ========================================================================
     2. DETERMINISTIC BUSINESS SOFTWARE FINDER (TOOL 1)
     ======================================================================== */
  const FUNCTION_TO_CATEGORY = {
    "accounting": {
      label: "Accounting & Bookkeeping",
      hubUrl: "accounting-bookkeeping-software.html",
      guideUrl: "best-accounting-software-for-llcs.html",
      guideLabel: "Best Accounting Software for LLCs",
      overlapsWith: ["bookkeeping", "invoicing", "expense-tracking"]
    },
    "bookkeeping": {
      label: "Accounting & Bookkeeping",
      hubUrl: "accounting-bookkeeping-software.html",
      guideUrl: "bookkeeping-software-for-small-businesses.html",
      guideLabel: "Bookkeeping Software for Small Businesses",
      overlapsWith: ["accounting", "invoicing", "expense-tracking"]
    },
    "invoicing": {
      label: "Invoicing & Payments",
      hubUrl: "invoicing-payments-software.html",
      guideUrl: "best-invoicing-software-for-small-businesses.html",
      guideLabel: "Best Invoicing Software for Small Businesses",
      overlapsWith: ["accounting", "bookkeeping"]
    },
    "expense-tracking": {
      label: "Expense Tracking",
      hubUrl: "accounting-bookkeeping-software.html",
      guideUrl: "expense-tracking-software-for-llcs.html",
      guideLabel: "Expense Tracking Software for LLC Owners",
      overlapsWith: ["accounting", "bookkeeping"]
    },
    "crm": {
      label: "CRM & Sales",
      hubUrl: "crm-sales-software.html",
      guideUrl: "best-crm-software-for-small-businesses.html",
      guideLabel: "Best CRM Software for Small Businesses",
      overlapsWith: ["email-marketing"]
    },
    "project-management": {
      label: "Productivity & Project Management",
      hubUrl: "productivity-project-management-software.html",
      guideUrl: "best-project-management-software-for-small-businesses.html",
      guideLabel: "Best Project Management Software",
      overlapsWith: ["documents-contracts"]
    },
    "website": {
      label: "Website & Online Presence",
      hubUrl: "website-ecommerce-software.html",
      guideUrl: "best-website-builders-for-small-businesses.html",
      guideLabel: "Best Website Builders for Small Businesses",
      overlapsWith: ["ecommerce"]
    },
    "ecommerce": {
      label: "E-commerce Platform",
      hubUrl: "website-ecommerce-software.html",
      guideUrl: "best-ecommerce-platforms-for-llc-owners.html",
      guideLabel: "Best E-commerce Platforms for LLC Owners",
      overlapsWith: ["website"]
    },
    "email-marketing": {
      label: "Email Marketing",
      hubUrl: "email-marketing-automation-software.html",
      guideUrl: "best-email-marketing-software-for-small-businesses.html",
      guideLabel: "Best Email Marketing Software",
      overlapsWith: ["crm", "workflow-automation"]
    },
    "documents-contracts": {
      label: "Documents & Contracts",
      hubUrl: "documents-contracts-software.html",
      guideUrl: "best-electronic-signature-software-for-small-businesses.html",
      guideLabel: "Best Electronic Signature Software",
      overlapsWith: []
    },
    "workflow-automation": {
      label: "Workflow Automation",
      hubUrl: "email-marketing-automation-software.html",
      guideUrl: "business-automation-tools-for-entrepreneurs.html",
      guideLabel: "Business Automation Tools for Entrepreneurs",
      overlapsWith: ["email-marketing", "crm"]
    }
  };

  function getTeamSeatCount(teamSize) {
    if (teamSize === "solo") return 1;
    if (teamSize === "2-5") return 3;
    if (teamSize === "6-10") return 8;
    if (teamSize === "11-25") return 15;
    return 30;
  }

  function estimateProductMonthlyCost(product, teamSize) {
    if (!product || product.freePlanAvailable) return 0;
    const base = Number(product.startingPaidMonthly);
    if (isNaN(base)) return null;
    if (product.perSeat) {
      const seats = getTeamSeatCount(teamSize);
      if (product.id === "monday-com") {
        return Math.max(3, seats) * 12;
      }
      return base * seats;
    }
    return base;
  }

  function scoreProductForFinder(product, answers) {
    let score = 0;
    const needs = answers.needs || [];

    const matchedNeeds = needs.filter((n) => Array.isArray(product.useCases) && product.useCases.includes(n));
    score += matchedNeeds.length * 30;

    if (Array.isArray(product.businessTypes)) {
      if (product.businessTypes.includes(answers.businessType)) score += 18;
      if (answers.businessType === "not-established" && product.freePlanAvailable) score += 10;
    }

    if (Array.isArray(product.teamSizeSuitability) && product.teamSizeSuitability.includes(answers.teamSize)) {
      score += 12;
    }

    if (answers.budget === "free") {
      if (!product.freePlanAvailable) return -9999;
      score += 25;
    } else if (answers.budget === "under-50") {
      const est = estimateProductMonthlyCost(product, answers.teamSize);
      if (product.freePlanAvailable) score += 15;
      else if (est !== null && est <= 49) score += 10;
      else score -= 12;
    } else if (answers.budget === "50-100") {
      const est = estimateProductMonthlyCost(product, answers.teamSize);
      if (est !== null && est <= 100) score += 8;
    }

    if (answers.priority === "low-cost" && product.freePlanAvailable) score += 14;
    if (answers.priority === "simplicity" && ["wave", "freshbooks", "pipedrive", "squarespace", "mailerlite", "square-invoices"].includes(product.id)) score += 12;
    if (answers.priority === "automation" && ["zapier", "brevo", "clickup", "zoho-books", "hubspot-crm"].includes(product.id)) score += 12;
    if (answers.priority === "collaboration" && ["xero", "notion", "clickup", "monday-com", "pandadoc"].includes(product.id)) score += 12;
    if (answers.priority === "integrations" && ["quickbooks-online", "xero", "hubspot-crm", "shopify", "zapier"].includes(product.id)) score += 12;
    if (answers.priority === "scalability" && ["quickbooks-online", "hubspot-crm", "shopify", "zoho-crm", "docusign"].includes(product.id)) score += 12;

    if (answers.stage === "planning" && product.freePlanAvailable) score += 6;
    if (answers.stage === "newly-formed" && product.freePlanAvailable) score += 4;

    return score;
  }

  function computeFinderRecommendations(answers, catalogInput) {
    const catalog = Array.isArray(catalogInput) ? catalogInput.filter((p) => p && p.publicationStatus === "published") : getCatalog();
    const needs = Array.isArray(answers.needs) ? answers.needs : [];

    // Consolidate overlapping operational needs into distinct core categories (avoid double-counting)
    const coreCategories = [];
    const seenCatLabels = new Set();
    const overlapNotes = [];

    const hasAcctGroup = needs.some((n) => ["accounting", "bookkeeping", "invoicing", "expense-tracking"].includes(n));
    if (hasAcctGroup) {
      const acctParts = needs.filter((n) => ["accounting", "bookkeeping", "invoicing", "expense-tracking"].includes(n));
      coreCategories.push({
        key: "finance-core",
        title: "Accounting, Bookkeeping & Invoicing",
        needsCovered: acctParts,
        hubUrl: "accounting-bookkeeping-software.html",
        guideUrl: "best-accounting-software-for-llcs.html",
        guideLabel: "Best Accounting Software for LLCs"
      });
      seenCatLabels.add("Accounting & Bookkeeping");
      if (acctParts.length > 1) {
        overlapNotes.push("You selected multiple financial functions (" + acctParts.join(", ") + "). Platforms like Wave, Zoho Books, FreshBooks, Xero, and QuickBooks Online combine accounting, bookkeeping, expense tracking, and invoicing inside a single tool—avoiding duplicate subscriptions.");
      }
    }

    const hasWebGroup = needs.some((n) => ["website", "ecommerce"].includes(n));
    if (hasWebGroup) {
      const webParts = needs.filter((n) => ["website", "ecommerce"].includes(n));
      coreCategories.push({
        key: "web-core",
        title: webParts.includes("ecommerce") ? "Website & E-commerce Storefront" : "Business Website Builder",
        needsCovered: webParts,
        hubUrl: "website-ecommerce-software.html",
        guideUrl: webParts.includes("ecommerce") ? "best-ecommerce-platforms-for-llc-owners.html" : "best-website-builders-for-small-businesses.html",
        guideLabel: webParts.includes("ecommerce") ? "Best E-commerce Platforms for LLC Owners" : "Best Website Builders for Small Businesses"
      });
      if (webParts.includes("website") && webParts.includes("ecommerce")) {
        overlapNotes.push("Shopify, Wix Core/Business, and Squarespace Core include both website hosting and online checkout in one platform, so you do not need separate website and e-commerce subscriptions.");
      }
    }

    needs.forEach((n) => {
      if (["accounting", "bookkeeping", "invoicing", "expense-tracking", "website", "ecommerce"].includes(n)) return;
      const meta = FUNCTION_TO_CATEGORY[n];
      if (!meta || seenCatLabels.has(meta.label)) return;
      seenCatLabels.add(meta.label);
      coreCategories.push({
        key: n,
        title: meta.label,
        needsCovered: [n],
        hubUrl: meta.hubUrl,
        guideUrl: meta.guideUrl,
        guideLabel: meta.guideLabel
      });
    });

    if (needs.includes("crm") && needs.includes("email-marketing")) {
      overlapNotes.push("HubSpot CRM and Brevo include both contact management and email campaigns at entry levels—test whether one combined tool meets your needs before buying separate CRM and newsletter plans.");
    }

    // Optional complementary categories based on business type & stage
    const optionalCategories = [];
    if (!hasAcctGroup) {
      optionalCategories.push({
        title: "Accounting & Financial Recordkeeping",
        reason: "Even if not selected now, separating business income and expenses early helps at tax time.",
        url: "how-to-set-up-accounting-for-an-llc.html"
      });
    }
    if (!needs.includes("documents-contracts") && ["freelancer", "consultant", "agency"].includes(answers.businessType)) {
      optionalCategories.push({
        title: "Documents & Client E-Signatures",
        reason: "Service businesses frequently need proposals and signed client agreements before starting work.",
        url: "documents-contracts-software.html"
      });
    }
    if (answers.businessType === "ecommerce" && !needs.includes("email-marketing")) {
      optionalCategories.push({
        title: "Email Marketing & Retention",
        reason: "E-commerce LLCs often rely on order follow-ups and customer newsletters for repeat sales.",
        url: "email-marketing-automation-software.html"
      });
    }

    // Pick top verified product options per core category without violating free-only constraint
    const recommendedProducts = [];
    const seenProductIds = new Set();

    coreCategories.forEach((catGroup) => {
      const candidates = catalog
        .filter((p) => catGroup.needsCovered.some((n) => Array.isArray(p.useCases) && p.useCases.includes(n)))
        .map((p) => ({ product: p, score: scoreProductForFinder(p, answers) }))
        .filter((x) => x.score > -1000)
        .sort((a, b) => b.score - a.score);

      const picked = [];
      for (let i = 0; i < candidates.length && picked.length < 2; i++) {
        const prod = candidates[i].product;
        if (!seenProductIds.has(prod.id)) {
          seenProductIds.add(prod.id);
          picked.push(prod);
        }
      }

      recommendedProducts.push({
        categoryTitle: catGroup.title,
        hubUrl: catGroup.hubUrl,
        guideUrl: catGroup.guideUrl,
        guideLabel: catGroup.guideLabel,
        products: picked
      });
    });

    // Compute honest budget guidance
    let budgetGuidance = "";
    let totalStartingPaid = 0;
    let unknownCostFlag = false;
    recommendedProducts.forEach((grp) => {
      if (grp.products.length > 0) {
        const primary = grp.products[0];
        if (!primary.freePlanAvailable) {
          const est = estimateProductMonthlyCost(primary, answers.teamSize);
          if (est === null) unknownCostFlag = true;
          else totalStartingPaid += est;
        }
      }
    });

    if (answers.budget === "free") {
      budgetGuidance = "Because you selected Free tools only, all primary product suggestions above offer verified $0 entry tiers. Paid-only software (such as FreshBooks, Xero, Pipedrive, Shopify, Squarespace, and DocuSign sending plans) is excluded from primary recommendations and should only be considered later if you outgrow free limits.";
    } else if (answers.budget === "under-50") {
      if (totalStartingPaid <= 50 && !unknownCostFlag) {
        budgetGuidance = "Combining free-tier tools for secondary functions with at most one low-cost starter paid tool can keep estimated starting software spend under $50/month, excluding payment processing fees and taxes.";
      } else {
        budgetGuidance = "Paid tiers across all selected categories (especially with multiple team seats) can exceed $50/month. Prioritize free tiers where available and verify per-seat costs in the Software Cost Calculator before subscribing.";
      }
    } else if (answers.budget === "50-100") {
      budgetGuidance = totalStartingPaid <= 100 && !unknownCostFlag
        ? "Your selected mix can fit within a $50–$100/month starting software budget if you combine free tiers with core paid tools, excluding payment processing fees or add-ons."
        : "Depending on seat counts and tier choices, paid software across these categories may exceed $100/month. Use the Software Cost Calculator to model exact per-seat and annual pricing.";
    } else if (answers.budget === "100-250") {
      budgetGuidance = "A $100–$250/month budget gives room for paid accounting plus specialized CRM, website, or project management tools—though per-seat pricing scales quickly above 5 users.";
    } else if (answers.budget === "250-plus") {
      budgetGuidance = "A $250+/month budget accommodates multi-seat operational suites, e-commerce plans, and automation connectors—review annual vs. monthly billing and avoid paying for overlapping features.";
    } else {
      budgetGuidance = "Start with free tiers or trial plans wherever possible so you only pay for software once your operational volume justifies the upgrade.";
    }

    const futurePaidNotes = answers.budget === "free"
      ? ["Optional future paid considerations (not required today): FreshBooks or QuickBooks Online for deeper CPA workflows, Pipedrive for visual sales pipelines, Shopify for dedicated e-commerce scaling, and DocuSign for enterprise envelope audits."]
      : [];

    return {
      answers,
      coreCategories,
      optionalCategories,
      recommendedProducts,
      overlapNotes,
      budgetGuidance,
      futurePaidNotes
    };
  }

  function initSoftwareFinder() {
    const shell = document.getElementById("softwareFinderApp");
    if (!shell) return;

    const totalSteps = 6;
    const defaultAnswers = {
      businessType: "",
      teamSize: "",
      stage: "",
      budget: "",
      needs: [],
      priority: ""
    };
    let state = {
      step: 1,
      answers: { ...defaultAnswers, needs: [] },
      completed: false
    };

    const QUESTIONS = [
      {
        step: 1,
        key: "businessType",
        title: "1. What best describes your business type?",
        subtitle: "Your business model determines whether you need invoicing, inventory, client pipelines, or booking tools.",
        multi: false,
        options: [
          { value: "freelancer", label: "Freelancer" },
          { value: "consultant", label: "Consultant" },
          { value: "agency", label: "Agency" },
          { value: "ecommerce", label: "E-commerce business" },
          { value: "local-business", label: "Local business" },
          { value: "single-member-llc", label: "Other small business / Single-member LLC" },
          { value: "not-established", label: "Business not yet established" }
        ]
      },
      {
        step: 2,
        key: "teamSize",
        title: "2. How many people will use your business software?",
        subtitle: "Team size affects whether per-seat pricing (like CRM or project management tools) stays affordable.",
        multi: false,
        options: [
          { value: "solo", label: "Solo (1 person)" },
          { value: "2-5", label: "2–5 people" },
          { value: "6-10", label: "6–10 people" },
          { value: "11-25", label: "11–25 people" },
          { value: "25+", label: "More than 25 people" }
        ]
      },
      {
        step: 3,
        key: "stage",
        title: "3. What stage is your business in?",
        subtitle: "Planning-stage founders can defer most paid tools until formation and banking are complete.",
        multi: false,
        options: [
          { value: "planning", label: "Planning" },
          { value: "newly-formed", label: "Newly formed" },
          { value: "operating", label: "Operating" },
          { value: "growing", label: "Growing" }
        ]
      },
      {
        step: 4,
        key: "budget",
        title: "4. What is your target monthly software budget?",
        subtitle: "Many new LLCs start with free tiers and add paid plans only when transaction or team limits are reached.",
        multi: false,
        options: [
          { value: "free", label: "Free tools only ($0/mo)" },
          { value: "under-50", label: "Under $50/month" },
          { value: "50-100", label: "$50–$100/month" },
          { value: "100-250", label: "$100–$250/month" },
          { value: "250-plus", label: "$250 or more/month" },
          { value: "not-sure", label: "Not sure yet" }
        ]
      },
      {
        step: 5,
        key: "needs",
        title: "5. Which operational functions do you need?",
        subtitle: "Select all that apply. Overlapping capabilities will be consolidated automatically.",
        multi: true,
        options: [
          { value: "accounting", label: "Accounting" },
          { value: "bookkeeping", label: "Bookkeeping" },
          { value: "invoicing", label: "Invoicing" },
          { value: "expense-tracking", label: "Expense tracking" },
          { value: "crm", label: "Customer management (CRM)" },
          { value: "project-management", label: "Project management" },
          { value: "website", label: "Website" },
          { value: "ecommerce", label: "E-commerce" },
          { value: "email-marketing", label: "Email marketing" },
          { value: "documents-contracts", label: "Documents and contracts" },
          { value: "workflow-automation", label: "Workflow automation" }
        ]
      },
      {
        step: 6,
        key: "priority",
        title: "6. What is your main software priority?",
        subtitle: "This helps break ties when multiple tools satisfy your core operational needs.",
        multi: false,
        options: [
          { value: "low-cost", label: "Low cost" },
          { value: "simplicity", label: "Simplicity" },
          { value: "automation", label: "Automation" },
          { value: "collaboration", label: "Collaboration" },
          { value: "integrations", label: "Integrations" },
          { value: "scalability", label: "Scalability" }
        ]
      }
    ];

    function findLabel(stepKey, val) {
      const q = QUESTIONS.find((x) => x.key === stepKey);
      if (!q) return val;
      const opt = q.options.find((o) => o.value === val);
      return opt ? opt.label : val;
    }

    function render(errorMsg) {
      if (state.completed) {
        renderResults();
        return;
      }

      const q = QUESTIONS[state.step - 1];
      const pct = Math.round((state.step / totalSteps) * 100);
      const selectedVal = state.answers[q.key];

      const optionsHtml = q.options.map((opt) => {
        const isSelected = q.multi
          ? Array.isArray(selectedVal) && selectedVal.includes(opt.value)
          : selectedVal === opt.value;
        return `
          <button type="button"
            class="bs-option-btn ${isSelected ? "selected" : ""}"
            data-val="${escapeHtml(opt.value)}"
            aria-pressed="${isSelected ? "true" : "false"}">
            <span>${isSelected ? "✓" : "○"}</span>
            <span>${escapeHtml(opt.label)}</span>
          </button>
        `;
      }).join("");

      shell.innerHTML = `
        <div style="display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap;">
          <span class="bs-badge">Step ${state.step} of ${totalSteps}</span>
          <span style="font-size:0.82rem; font-weight:700; color:#475569;">${pct}% Complete</span>
        </div>
        <div class="bs-progress-track" role="progressbar" aria-valuenow="${pct}" aria-valuemin="0" aria-valuemax="100" aria-label="Software Finder Progress">
          <div class="bs-progress-fill" style="width:${pct}%"></div>
        </div>
        <h2 style="margin-top:0.25rem; font-size:1.35rem; color:#12304A;">${escapeHtml(q.title)}</h2>
        <p style="color:#475569; margin-bottom:0.5rem;">${escapeHtml(q.subtitle)}</p>
        ${errorMsg ? `<div class="bs-error-msg" role="alert">${escapeHtml(errorMsg)}</div>` : ""}
        <div class="bs-option-grid" id="finderOptionGrid">${optionsHtml}</div>
        <div style="display:flex; justify-content:space-between; align-items:center; gap:0.75rem; flex-wrap:wrap; padding-top:1rem; border-top:1px solid #E2E8F0;">
          <div style="display:flex; gap:0.65rem;">
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="finderBackBtn" ${state.step === 1 ? "disabled" : ""}>← Back</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="finderResetBtn">Reset</button>
          </div>
          <button type="button" class="bs-btn-sm bs-btn-sm--primary" id="finderNextBtn">
            ${state.step === totalSteps ? "View Software Recommendations →" : "Next Step →"}
          </button>
        </div>
      `;

      shell.querySelectorAll(".bs-option-btn").forEach((btn) => {
        btn.addEventListener("click", () => {
          const val = btn.getAttribute("data-val");
          if (q.multi) {
            const arr = Array.isArray(state.answers.needs) ? [...state.answers.needs] : [];
            const idx = arr.indexOf(val);
            if (idx >= 0) arr.splice(idx, 1);
            else arr.push(val);
            state.answers.needs = arr;
          } else {
            state.answers[q.key] = val;
          }
          render("");
        });
      });

      const backBtn = document.getElementById("finderBackBtn");
      if (backBtn) {
        backBtn.addEventListener("click", () => {
          if (state.step > 1) {
            state.step -= 1;
            render("");
          }
        });
      }

      const resetBtn = document.getElementById("finderResetBtn");
      if (resetBtn) {
        resetBtn.addEventListener("click", () => {
          state = { step: 1, answers: { ...defaultAnswers, needs: [] }, completed: false };
          render("");
        });
      }

      const nextBtn = document.getElementById("finderNextBtn");
      if (nextBtn) {
        nextBtn.addEventListener("click", () => {
          if (q.multi) {
            if (!state.answers.needs || state.answers.needs.length === 0) {
              render("Please select at least one operational function so we can generate relevant categories.");
              return;
            }
          } else if (!state.answers[q.key]) {
            render("Please select an option before continuing.");
            return;
          }

          if (state.step < totalSteps) {
            state.step += 1;
            render("");
          } else {
            state.completed = true;
            renderResults();
          }
        });
      }
    }

    function renderResults() {
      const rec = computeFinderRecommendations(state.answers);
      const needsLabels = rec.answers.needs.map((n) => findLabel("needs", n)).join(", ");

      const productBlocksHtml = rec.recommendedProducts.map((grp) => {
        const cards = grp.products.length > 0
          ? grp.products.map((p) => `
              <div style="background:#F8FAFC; border:1px solid #E2E8F0; border-radius:10px; padding:1rem; margin-top:0.65rem;">
                <div style="display:flex; justify-content:space-between; align-items:center; gap:0.5rem; flex-wrap:wrap;">
                  <strong style="color:#12304A; font-size:1rem;">${escapeHtml(p.name)}</strong>
                  <span class="${p.freePlanAvailable ? "bs-badge" : "bs-badge bs-badge--neutral"}">${p.freePlanAvailable ? "Free Tier Available" : "Paid / Trial"}</span>
                </div>
                <p style="margin:0.45rem 0; font-size:0.88rem; color:#334155;">${escapeHtml(p.editorialAssessment)}</p>
                <p style="margin:0.35rem 0; font-size:0.82rem; color:#475569;"><strong>Pricing:</strong> ${escapeHtml(p.pricingSummary)}</p>
                <p style="margin:0.35rem 0; font-size:0.82rem; color:#78350F;"><strong>Key Limitation:</strong> ${escapeHtml((p.importantLimitations && p.importantLimitations[0]) || "Review official plan limits before subscribing.")}</p>
                <div style="margin-top:0.6rem; display:flex; gap:1rem; flex-wrap:wrap;">
                  <a href="${escapeHtml(p.reviewUrl)}" class="bs-card-link">Read Overview →</a>
                  <a href="${escapeHtml(p.officialPricingUrl)}" target="_blank" rel="noopener noreferrer" style="font-size:0.82rem; font-weight:600; color:#475569;">Official Pricing ↗</a>
                </div>
              </div>
            `).join("")
          : `<p style="font-size:0.88rem; color:#475569;">No researched product matched every strict filter; explore the <a href="${escapeHtml(grp.hubUrl)}">category hub</a> for manual and category-level guidance.</p>`;

        return `
          <div style="border:1px solid #CBD5E1; border-radius:14px; padding:1.25rem; margin-bottom:1rem; background:#FFFFFF;">
            <div style="display:flex; justify-content:space-between; align-items:center; gap:0.75rem; flex-wrap:wrap;">
              <h3 style="margin:0; font-size:1.12rem; color:#12304A;">${escapeHtml(grp.categoryTitle)}</h3>
              <a href="${escapeHtml(grp.guideUrl)}" style="font-size:0.84rem; font-weight:700; color:#0E7490;">${escapeHtml(grp.guideLabel)} →</a>
            </div>
            ${cards}
          </div>
        `;
      }).join("");

      const overlapHtml = rec.overlapNotes.length > 0
        ? `<div class="info-callout-light"><strong>Overlapping Functionality Note:</strong><ul style="margin:0.4rem 0 0 1.2rem;">${rec.overlapNotes.map((n) => `<li>${escapeHtml(n)}</li>`).join("")}</ul></div>`
        : "";

      const optionalHtml = rec.optionalCategories.length > 0
        ? `<div style="margin-top:1.5rem;"><h3 style="font-size:1.1rem; color:#12304A;">Optional Future Categories</h3><div class="bs-card-grid">${rec.optionalCategories.map((c) => `
            <div class="bs-card">
              <div><h4 style="margin:0 0 0.35rem; color:#12304A;">${escapeHtml(c.title)}</h4><p>${escapeHtml(c.reason)}</p></div>
              <a href="${escapeHtml(c.url)}" class="bs-card-link">Explore Guide →</a>
            </div>`).join("")}</div></div>`
        : "";

      const futurePaidHtml = rec.futurePaidNotes.length > 0
        ? `<div class="warning-callout-light"><strong>Free-Only Budget Guardrail:</strong> ${escapeHtml(rec.futurePaidNotes[0])}</div>`
        : "";

      shell.innerHTML = `
        <div style="display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap; margin-bottom:1rem;">
          <div>
            <span class="bs-badge">Recommendation Ready</span>
            <h2 style="margin:0.4rem 0 0.25rem; color:#12304A;">Your Business Software Stack Plan</h2>
          </div>
          <div class="bs-no-print" style="display:flex; gap:0.5rem; flex-wrap:wrap;">
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="finderEditAnswersBtn">Edit Answers</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="finderRestartBtn">Restart</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--primary" id="finderPrintBtn">Print Results</button>
          </div>
        </div>

        <div class="bs-summary-grid">
          <div class="bs-stat-box"><div class="bs-stat-label">Business Type</div><div style="font-weight:700; color:#12304A;">${escapeHtml(findLabel("businessType", rec.answers.businessType))}</div></div>
          <div class="bs-stat-box"><div class="bs-stat-label">Team Size</div><div style="font-weight:700; color:#12304A;">${escapeHtml(findLabel("teamSize", rec.answers.teamSize))}</div></div>
          <div class="bs-stat-box"><div class="bs-stat-label">Stage</div><div style="font-weight:700; color:#12304A;">${escapeHtml(findLabel("stage", rec.answers.stage))}</div></div>
          <div class="bs-stat-box"><div class="bs-stat-label">Budget Target</div><div style="font-weight:700; color:#12304A;">${escapeHtml(findLabel("budget", rec.answers.budget))}</div></div>
          <div class="bs-stat-box"><div class="bs-stat-label">Main Priority</div><div style="font-weight:700; color:#12304A;">${escapeHtml(findLabel("priority", rec.answers.priority))}</div></div>
          <div class="bs-stat-box"><div class="bs-stat-label">Selected Needs</div><div style="font-weight:600; font-size:0.85rem; color:#334155;">${escapeHtml(needsLabels)}</div></div>
        </div>

        <div class="callout-blue-light">
          <strong>Budget &amp; Pricing Considerations:</strong> ${escapeHtml(rec.budgetGuidance)}
        </div>

        ${overlapHtml}
        ${futurePaidHtml}

        <h3 style="font-size:1.2rem; color:#12304A; margin:1.5rem 0 0.85rem;">Recommended Core Software Categories &amp; Verified Options</h3>
        ${productBlocksHtml}
        ${optionalHtml}

        <div style="margin-top:1.5rem; padding:1.25rem; background:#F8FAFC; border:1px solid #CBD5E1; border-radius:12px;">
          <h3 style="margin-top:0; font-size:1.05rem; color:#12304A;">Suggested Next Steps</h3>
          <ol style="margin:0.5rem 0 0 1.25rem; color:#334155;">
            <li>Estimate exact monthly and Year 1 costs in our <a href="business-software-cost-calculator.html">Business Software Cost Calculator</a>.</li>
            <li>Track security, permissions, and account rollout using our <a href="business-software-checklist.html">Business Software Setup Checklist</a>.</li>
            <li>If your LLC is not yet formed or needs an EIN or bank account first, review <a href="business-setup.html">After LLC Formation Setup</a>.</li>
          </ol>
        </div>
      `;

      document.getElementById("finderEditAnswersBtn")?.addEventListener("click", () => {
        state.completed = false;
        state.step = 1;
        render("");
      });
      document.getElementById("finderRestartBtn")?.addEventListener("click", () => {
        state = { step: 1, answers: { ...defaultAnswers, needs: [] }, completed: false };
        render("");
      });
      document.getElementById("finderPrintBtn")?.addEventListener("click", () => window.print());
    }

    render("");
  }

  /* ========================================================================
     3. BUSINESS SOFTWARE COST CALCULATOR (TOOL 2)
     ======================================================================== */
  function toCents(amount) {
    return Math.round((Number(amount) || 0) * 100);
  }

  function calculateEntryCosts(entry) {
    const freq = entry.billingFrequency || "monthly";
    const subCents = Math.max(0, toCents(entry.subscriptionAmount));
    const seats = entry.pricingModel === "per-seat" ? Math.max(1, parseInt(entry.seats, 10) || 1) : 1;
    const setupCents = Math.max(0, toCents(entry.setupCost));
    const extraMonthlyCents = Math.max(0, toCents(entry.extraMonthlyCost));
    const extraSeats = entry.extraMonthlyScope === "per-seat" ? Math.max(1, parseInt(entry.seats, 10) || 1) : 1;

    let baseAnnualCents = 0;
    let oneTimeCents = setupCents;

    if (freq === "monthly") {
      baseAnnualCents = subCents * (entry.pricingModel === "per-seat" ? seats : 1) * 12;
    } else if (freq === "annual") {
      baseAnnualCents = subCents * (entry.pricingModel === "per-seat" ? seats : 1);
    } else if (freq === "one-time") {
      baseAnnualCents = 0;
      oneTimeCents += subCents;
    } else if (freq === "free") {
      baseAnnualCents = 0;
    }

    const extraAnnualCents = extraMonthlyCents * extraSeats * 12;
    const annualRecurringCents = baseAnnualCents + extraAnnualCents;
    const monthlyEquivalentCents = Math.round(annualRecurringCents / 12);
    const firstYearCents = annualRecurringCents + oneTimeCents;

    return {
      monthlyEquivalent: annualRecurringCents / 1200,
      annualRecurring: annualRecurringCents / 100,
      oneTime: oneTimeCents / 100,
      firstYear: firstYearCents / 100,
      subsequentAnnual: annualRecurringCents / 100,
      _annualRecurringCents: annualRecurringCents,
      _oneTimeCents: oneTimeCents,
      _firstYearCents: firstYearCents,
      _monthlyEquivalentRaw: monthlyEquivalentCents / 100
    };
  }

  function calculatePortfolioSummary(entries, monthlyBudget) {
    let totalAnnualCents = 0;
    let totalOneTimeCents = 0;
    const categoryTotals = {};

    (entries || []).forEach((e) => {
      const c = calculateEntryCosts(e);
      totalAnnualCents += c._annualRecurringCents;
      totalOneTimeCents += c._oneTimeCents;
      const cat = e.category || "Other Business Software";
      if (!categoryTotals[cat]) {
        categoryTotals[cat] = { annualCents: 0, oneTimeCents: 0, firstYearCents: 0 };
      }
      categoryTotals[cat].annualCents += c._annualRecurringCents;
      categoryTotals[cat].oneTimeCents += c._oneTimeCents;
      categoryTotals[cat].firstYearCents += c._firstYearCents;
    });

    const totalFirstYearCents = totalAnnualCents + totalOneTimeCents;
    const monthlyEquivalent = totalAnnualCents / 1200;
    const annualRecurring = totalAnnualCents / 100;
    const totalOneTime = totalOneTimeCents / 100;
    const firstYearCost = totalFirstYearCents / 100;
    const subsequentAnnualCost = annualRecurring;

    let highestCategory = null;
    let highestCents = -1;
    const categoryBreakdown = Object.keys(categoryTotals).map((cat) => {
      const row = categoryTotals[cat];
      if (row.firstYearCents > highestCents) {
        highestCents = row.firstYearCents;
        highestCategory = cat;
      }
      return {
        category: cat,
        monthlyEquivalent: row.annualCents / 1200,
        annualRecurring: row.annualCents / 100,
        oneTime: row.oneTimeCents / 100,
        firstYear: row.firstYearCents / 100
      };
    });

    let budgetComparison = null;
    const budgetNum = Number(monthlyBudget);
    if (monthlyBudget !== "" && monthlyBudget !== null && !isNaN(budgetNum) && budgetNum >= 0) {
      const diff = budgetNum - monthlyEquivalent;
      budgetComparison = {
        targetMonthly: budgetNum,
        difference: diff,
        withinBudget: diff >= -0.005
      };
    }

    return {
      monthlyEquivalent,
      annualRecurring,
      totalOneTime,
      firstYearCost,
      subsequentAnnualCost,
      categoryBreakdown,
      highestCategory,
      budgetComparison
    };
  }

  function initSoftwareCostCalculator() {
    const app = document.getElementById("softwareCostCalcApp");
    if (!app) return;

    if (!document.getElementById("calcEntryForm")) {
      app.innerHTML = `
        <div style="display:flex; justify-content:space-between; align-items:flex-start; gap:1rem; flex-wrap:wrap; margin-bottom:1.25rem;">
          <div>
            <h2 style="margin:0 0 0.25rem; font-size:1.35rem; color:#12304A;">Software Subscription &amp; Setup Estimator</h2>
            <p style="margin:0; font-size:0.9rem; color:#475569;">Add recurring tools, per-seat licenses, annual plans, free software, or one-time purchases to calculate accurate Year 1 and ongoing expenses.</p>
          </div>
          <div class="bs-action-row bs-no-print" style="margin-top:0;">
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="calcLoadSampleBtn">Load Sample Stack (A&ndash;D)</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="calcResetAllBtn">Reset Calculator</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="calcPrintBtn">Print Summary</button>
          </div>
        </div>

        <form id="calcEntryForm" class="bs-no-print" style="background:#F8FAFC; border:1px solid #CBD5E1; border-radius:14px; padding:1.25rem; margin-bottom:1.5rem;" novalidate>
          <div id="calcFormError" class="bs-error-msg" role="alert" style="display:none;"></div>
          <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(195px, 1fr)); gap:0.85rem;">
            <div class="bs-field">
              <label for="calcSwName">Software Name *</label>
              <input id="calcSwName" type="text" class="bs-input" placeholder="e.g. QuickBooks, FreshBooks" required>
            </div>
            <div class="bs-field">
              <label for="calcSwCategory">Category</label>
              <select id="calcSwCategory" class="bs-select">
                <option value="Accounting & Bookkeeping">Accounting &amp; Bookkeeping</option>
                <option value="Invoicing & Payments">Invoicing &amp; Payments</option>
                <option value="CRM & Sales">CRM &amp; Sales</option>
                <option value="Productivity & Project Management">Productivity &amp; Project Management</option>
                <option value="Website & E-commerce">Website &amp; E-commerce</option>
                <option value="Email Marketing & Automation">Email Marketing &amp; Automation</option>
                <option value="Documents & Contracts">Documents &amp; Contracts</option>
                <option value="Other Business Software">Other Business Software</option>
              </select>
            </div>
            <div class="bs-field">
              <label for="calcSwFrequency">Billing Frequency</label>
              <select id="calcSwFrequency" class="bs-select">
                <option value="monthly">Monthly Subscription</option>
                <option value="annual">Annual Subscription</option>
                <option value="one-time">One-Time Purchase</option>
                <option value="free">Free ($0)</option>
              </select>
            </div>
            <div class="bs-field">
              <label for="calcSwPricingModel">Pricing Scope</label>
              <select id="calcSwPricingModel" class="bs-select">
                <option value="flat-rate">Flat-Rate</option>
                <option value="per-seat">Per-Seat (Multiplies by Seats)</option>
              </select>
            </div>
            <div class="bs-field">
              <label for="calcSwAmount">Subscription / Purchase ($)</label>
              <input id="calcSwAmount" type="number" min="0" step="0.01" class="bs-input" value="0" required>
            </div>
            <div class="bs-field">
              <label for="calcSwSeats">Number of Seats</label>
              <input id="calcSwSeats" type="number" min="1" step="1" class="bs-input" value="1">
            </div>
            <div class="bs-field">
              <label for="calcSwSetup">Optional One-Time Setup ($)</label>
              <input id="calcSwSetup" type="number" min="0" step="0.01" class="bs-input" value="0">
            </div>
            <div class="bs-field">
              <label for="calcSwExtraMonthly">Additional Monthly Fee ($)</label>
              <input id="calcSwExtraMonthly" type="number" min="0" step="0.01" class="bs-input" value="0">
            </div>
            <div class="bs-field">
              <label for="calcSwExtraScope">Additional Monthly Fee Scope</label>
              <select id="calcSwExtraScope" class="bs-select">
                <option value="flat-rate">Flat-Rate (Once per org)</option>
                <option value="per-seat">Per-Seat (Multiplies by Seats)</option>
              </select>
            </div>
          </div>

          <div style="display:flex; justify-content:space-between; align-items:flex-end; gap:1rem; flex-wrap:wrap; margin-top:1rem; padding-top:1rem; border-top:1px solid #E2E8F0;">
            <div class="bs-field" style="min-width:230px; max-width:290px;">
              <label for="calcMonthlyBudget">Optional Target Monthly Budget ($)</label>
              <input id="calcMonthlyBudget" type="number" min="0" step="0.01" class="bs-input" placeholder="e.g. 100">
            </div>
            <div style="display:flex; gap:0.65rem; flex-wrap:wrap;">
              <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="calcCancelEditBtn" style="display:none;">Cancel Edit</button>
              <button type="submit" class="bs-btn-sm bs-btn-sm--primary" id="calcSubmitEntryBtn">+ Add Software Entry</button>
            </div>
          </div>
        </form>

        <div class="bs-summary-grid" role="region" aria-label="Software Cost Summary Totals">
          <div class="bs-stat-box">
            <div class="bs-stat-label">Monthly Equivalent</div>
            <div class="bs-stat-value" id="outMonthlyEq">$0.00</div>
          </div>
          <div class="bs-stat-box">
            <div class="bs-stat-label">Annual Recurring</div>
            <div class="bs-stat-value" id="outAnnualRec">$0.00</div>
          </div>
          <div class="bs-stat-box">
            <div class="bs-stat-label">One-Time Expenses</div>
            <div class="bs-stat-value" id="outOneTime">$0.00</div>
          </div>
          <div class="bs-stat-box" style="border-color:#0E7490; background:#E6F7F7;">
            <div class="bs-stat-label" style="color:#0E7490;">Estimated Year 1 Cost</div>
            <div class="bs-stat-value" id="outFirstYear">$0.00</div>
          </div>
          <div class="bs-stat-box">
            <div class="bs-stat-label">Subsequent Annual</div>
            <div class="bs-stat-value" id="outSubsequent">$0.00</div>
          </div>
          <div class="bs-stat-box">
            <div class="bs-stat-label">Highest-Cost Category</div>
            <div class="bs-stat-value" id="outHighestCat" style="font-size:0.98rem;">—</div>
          </div>
        </div>

        <div id="outBudgetStatus" style="margin-bottom:1.25rem; font-size:0.92rem; font-weight:700; color:#475569;"></div>

        <h3 style="font-size:1.1rem; color:#12304A; margin-bottom:0.5rem;">Entered Software Subscriptions &amp; Costs</h3>
        <div class="bs-table-wrap" style="margin-top:0.5rem;">
          <table class="bs-table">
            <thead>
              <tr>
                <th>Software &amp; Category</th>
                <th>Billing &amp; Scope</th>
                <th>Monthly Eq.</th>
                <th>Annual Rec.</th>
                <th>One-Time</th>
                <th>Year 1 Total</th>
                <th class="bs-no-print">Actions</th>
              </tr>
            </thead>
            <tbody id="calcEntriesBody"></tbody>
          </table>
        </div>

        <h3 style="font-size:1.1rem; color:#12304A; margin-bottom:0.5rem;">Category Breakdown</h3>
        <div class="bs-table-wrap" style="margin-top:0.5rem;">
          <table class="bs-table">
            <thead>
              <tr>
                <th>Category</th>
                <th>Monthly Eq.</th>
                <th>Annual Recurring</th>
                <th>One-Time</th>
                <th>Year 1 Total</th>
              </tr>
            </thead>
            <tbody id="calcCategoryBreakdownBody"></tbody>
          </table>
        </div>
      `;
    }

    let entries = [
      { id: 1, name: "Wave Starter", category: "Accounting & Bookkeeping", subscriptionAmount: 0, billingFrequency: "free", pricingModel: "flat-rate", seats: 1, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" },
      { id: 2, name: "Wix Core (Annual Plan)", category: "Website & E-commerce", subscriptionAmount: 348, billingFrequency: "annual", pricingModel: "flat-rate", seats: 1, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" }
    ];
    let nextId = 3;
    let editingId = null;

    const form = document.getElementById("calcEntryForm");
    const nameEl = document.getElementById("calcSwName");
    const catEl = document.getElementById("calcSwCategory");
    const freqEl = document.getElementById("calcSwFrequency");
    const modelEl = document.getElementById("calcSwPricingModel");
    const amountEl = document.getElementById("calcSwAmount");
    const seatsEl = document.getElementById("calcSwSeats");
    const setupEl = document.getElementById("calcSwSetup");
    const extraEl = document.getElementById("calcSwExtraMonthly");
    const extraScopeEl = document.getElementById("calcSwExtraScope");
    const budgetEl = document.getElementById("calcMonthlyBudget");
    const errorEl = document.getElementById("calcFormError");
    const submitBtn = document.getElementById("calcSubmitEntryBtn");
    const cancelEditBtn = document.getElementById("calcCancelEditBtn");
    const resetBtn = document.getElementById("calcResetAllBtn");
    const loadSampleBtn = document.getElementById("calcLoadSampleBtn");
    const printBtn = document.getElementById("calcPrintBtn");

    function syncFieldAvailability() {
      const freq = freqEl ? freqEl.value : "monthly";
      const model = modelEl ? modelEl.value : "flat-rate";
      if (amountEl) {
        if (freq === "free") {
          amountEl.value = "0";
          amountEl.disabled = true;
        } else {
          amountEl.disabled = false;
        }
      }
      if (seatsEl) {
        const needsSeats = (model === "per-seat" || (extraScopeEl && extraScopeEl.value === "per-seat")) && freq !== "one-time";
        seatsEl.disabled = !needsSeats;
        if (!needsSeats) seatsEl.value = "1";
      }
    }

    function clearForm() {
      editingId = null;
      if (form) form.reset();
      if (seatsEl) seatsEl.value = "1";
      if (setupEl) setupEl.value = "0";
      if (extraEl) extraEl.value = "0";
      if (submitBtn) submitBtn.textContent = "+ Add Software Entry";
      if (cancelEditBtn) cancelEditBtn.style.display = "none";
      if (errorEl) {
        errorEl.style.display = "none";
        errorEl.textContent = "";
      }
      syncFieldAvailability();
    }

    function showError(msg) {
      if (!errorEl) return;
      errorEl.textContent = msg;
      errorEl.style.display = "block";
    }

    function renderOutputs() {
      const budgetRaw = budgetEl ? budgetEl.value.trim() : "";
      const summary = calculatePortfolioSummary(entries, budgetRaw === "" ? "" : Number(budgetRaw));

      const setTxt = (id, val) => {
        const el = document.getElementById(id);
        if (el) el.textContent = val;
      };
      setTxt("outMonthlyEq", formatCurrency(summary.monthlyEquivalent));
      setTxt("outAnnualRec", formatCurrency(summary.annualRecurring));
      setTxt("outOneTime", formatCurrency(summary.totalOneTime));
      setTxt("outFirstYear", formatCurrency(summary.firstYearCost));
      setTxt("outSubsequent", formatCurrency(summary.subsequentAnnualCost));
      setTxt("outHighestCat", summary.highestCategory || "—");

      const budgetOutEl = document.getElementById("outBudgetStatus");
      if (budgetOutEl) {
        if (!summary.budgetComparison) {
          budgetOutEl.textContent = "Enter a target monthly budget above to compare.";
          budgetOutEl.style.color = "#475569";
        } else if (summary.budgetComparison.withinBudget) {
          budgetOutEl.textContent = `Within target by ${formatCurrency(summary.budgetComparison.difference)}/mo (${formatCurrency(summary.budgetComparison.targetMonthly)}/mo goal).`;
          budgetOutEl.style.color = "#065F46";
        } else {
          budgetOutEl.textContent = `Over target by ${formatCurrency(Math.abs(summary.budgetComparison.difference))}/mo (${formatCurrency(summary.budgetComparison.targetMonthly)}/mo goal).`;
          budgetOutEl.style.color = "#991B1B";
        }
      }

      const tbody = document.getElementById("calcEntriesBody");
      if (tbody) {
        if (entries.length === 0) {
          tbody.innerHTML = `<tr><td colspan="7" style="text-align:center; padding:1.5rem; color:#475569;">No software entries added yet. Use the form above to add subscriptions, annual plans, free tiers, or one-time tools.</td></tr>`;
        } else {
          tbody.innerHTML = entries.map((entry) => {
            const c = calculateEntryCosts(entry);
            const scopeLabel = entry.pricingModel === "per-seat" ? `${entry.seats} seat(s)` : "Flat-rate";
            const extraNote = entry.extraMonthlyCost > 0
              ? `<br><span style="font-size:0.75rem; color:#475569;">+${formatCurrency(entry.extraMonthlyCost)}/mo (${entry.extraMonthlyScope})</span>`
              : "";
            return `
              <tr>
                <td><strong>${escapeHtml(entry.name)}</strong><br><span style="font-size:0.76rem; color:#475569;">${escapeHtml(entry.category)}</span></td>
                <td>${escapeHtml(entry.billingFrequency)} (${escapeHtml(scopeLabel)})${extraNote}</td>
                <td>${formatCurrency(c.monthlyEquivalent)}</td>
                <td>${formatCurrency(c.annualRecurring)}</td>
                <td>${formatCurrency(c.oneTime)}</td>
                <td><strong>${formatCurrency(c.firstYear)}</strong></td>
                <td class="bs-no-print" style="white-space:nowrap;">
                  <button type="button" class="bs-btn-sm bs-btn-sm--outline calc-edit-btn" data-id="${entry.id}" style="padding:0.3rem 0.6rem; font-size:0.76rem;">Edit</button>
                  <button type="button" class="bs-btn-sm bs-btn-sm--outline calc-del-btn" data-id="${entry.id}" style="padding:0.3rem 0.6rem; font-size:0.76rem; color:#991B1B !important; border-color:#FCA5A5;">Remove</button>
                </td>
              </tr>
            `;
          }).join("");

          tbody.querySelectorAll(".calc-edit-btn").forEach((btn) => {
            btn.addEventListener("click", () => {
              const id = Number(btn.getAttribute("data-id"));
              const item = entries.find((x) => x.id === id);
              if (!item) return;
              editingId = id;
              if (nameEl) nameEl.value = item.name;
              if (catEl) catEl.value = item.category;
              if (freqEl) freqEl.value = item.billingFrequency;
              if (modelEl) modelEl.value = item.pricingModel;
              if (amountEl) amountEl.value = String(item.subscriptionAmount);
              if (seatsEl) seatsEl.value = String(item.seats);
              if (setupEl) setupEl.value = String(item.setupCost);
              if (extraEl) extraEl.value = String(item.extraMonthlyCost);
              if (extraScopeEl) extraScopeEl.value = item.extraMonthlyScope;
              if (submitBtn) submitBtn.textContent = "Save Changes";
              if (cancelEditBtn) cancelEditBtn.style.display = "inline-flex";
              syncFieldAvailability();
              nameEl?.focus();
            });
          });

          tbody.querySelectorAll(".calc-del-btn").forEach((btn) => {
            btn.addEventListener("click", () => {
              const id = Number(btn.getAttribute("data-id"));
              entries = entries.filter((x) => x.id !== id);
              if (editingId === id) clearForm();
              renderOutputs();
            });
          });
        }
      }

      const catBody = document.getElementById("calcCategoryBreakdownBody");
      if (catBody) {
        if (summary.categoryBreakdown.length === 0) {
          catBody.innerHTML = `<tr><td colspan="5" style="text-align:center; padding:1rem; color:#475569;">Add software entries to view category totals.</td></tr>`;
        } else {
          catBody.innerHTML = summary.categoryBreakdown.map((row) => `
            <tr>
              <td><strong>${escapeHtml(row.category)}</strong></td>
              <td>${formatCurrency(row.monthlyEquivalent)}</td>
              <td>${formatCurrency(row.annualRecurring)}</td>
              <td>${formatCurrency(row.oneTime)}</td>
              <td><strong>${formatCurrency(row.firstYear)}</strong></td>
            </tr>
          `).join("");
        }
      }
    }

    if (form) {
      form.addEventListener("submit", (e) => {
        e.preventDefault();
        if (errorEl) errorEl.style.display = "none";

        const name = nameEl ? nameEl.value.trim() : "";
        const category = catEl ? catEl.value : "Other Business Software";
        const billingFrequency = freqEl ? freqEl.value : "monthly";
        const pricingModel = modelEl ? modelEl.value : "flat-rate";
        const amount = billingFrequency === "free" ? 0 : Number(amountEl ? amountEl.value : 0);
        const seats = parseInt(seatsEl ? seatsEl.value : "1", 10);
        const setupCost = Number(setupEl && setupEl.value !== "" ? setupEl.value : 0);
        const extraMonthlyCost = Number(extraEl && extraEl.value !== "" ? extraEl.value : 0);
        const extraMonthlyScope = extraScopeEl ? extraScopeEl.value : "flat-rate";

        if (!name) {
          showError("Please enter a software name.");
          return;
        }
        if (isNaN(amount) || amount < 0) {
          showError("Subscription or purchase amount must be zero or a positive number.");
          return;
        }
        if (isNaN(seats) || seats < 1) {
          showError("Number of seats must be at least 1.");
          return;
        }
        if (isNaN(setupCost) || setupCost < 0 || isNaN(extraMonthlyCost) || extraMonthlyCost < 0) {
          showError("Setup and additional recurring costs cannot be negative.");
          return;
        }

        const payload = {
          id: editingId !== null ? editingId : nextId++,
          name,
          category,
          subscriptionAmount: amount,
          billingFrequency,
          pricingModel,
          seats,
          setupCost,
          extraMonthlyCost,
          extraMonthlyScope
        };

        if (editingId !== null) {
          entries = entries.map((x) => (x.id === editingId ? payload : x));
        } else {
          entries.push(payload);
        }

        clearForm();
        renderOutputs();
      });
    }

    [freqEl, modelEl, extraScopeEl].forEach((el) => {
      if (el) el.addEventListener("change", syncFieldAvailability);
    });
    if (budgetEl) budgetEl.addEventListener("input", renderOutputs);
    if (cancelEditBtn) cancelEditBtn.addEventListener("click", clearForm);
    if (resetBtn) {
      resetBtn.addEventListener("click", () => {
        entries = [];
        if (budgetEl) budgetEl.value = "";
        clearForm();
        renderOutputs();
      });
    }
    if (loadSampleBtn) {
      loadSampleBtn.addEventListener("click", () => {
        entries = [
          { id: nextId++, name: "FreshBooks Lite", category: "Accounting & Bookkeeping", subscriptionAmount: 20, billingFrequency: "monthly", pricingModel: "flat-rate", seats: 1, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" },
          { id: nextId++, name: "Team Project Tool (3 seats)", category: "Productivity & Project Management", subscriptionAmount: 15, billingFrequency: "monthly", pricingModel: "per-seat", seats: 3, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" },
          { id: nextId++, name: "Domain & Annual Utility", category: "Website & E-commerce", subscriptionAmount: 120, billingFrequency: "annual", pricingModel: "flat-rate", seats: 1, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" },
          { id: nextId++, name: "One-Time Template License", category: "Documents & Contracts", subscriptionAmount: 100, billingFrequency: "one-time", pricingModel: "flat-rate", seats: 1, setupCost: 0, extraMonthlyCost: 0, extraMonthlyScope: "flat-rate" }
        ];
        clearForm();
        renderOutputs();
      });
    }
    if (printBtn) printBtn.addEventListener("click", () => window.print());

    syncFieldAvailability();
    renderOutputs();
  }

  /* ========================================================================
     4. BUSINESS SOFTWARE SETUP CHECKLIST (TOOL 3)
     ======================================================================== */
  const CHECKLIST_CATEGORIES = [
    {
      id: "financial-organization",
      title: "Financial organization",
      guideUrl: "how-to-set-up-accounting-for-an-llc.html",
      guideLabel: "How to Set Up Accounting for an LLC",
      tasks: [
        "Identify financial management requirements.",
        "Organize business financial records.",
        "Determine appropriate accounting workflows.",
        "Review expense tracking requirements."
      ]
    },
    {
      id: "accounting-bookkeeping",
      title: "Accounting and bookkeeping",
      guideUrl: "best-accounting-software-for-llcs.html",
      guideLabel: "Best Accounting Software for LLCs",
      tasks: [
        "Evaluate accounting software needs.",
        "Compare relevant software options.",
        "Configure appropriate bookkeeping workflows.",
        "Establish a regular financial review process."
      ]
    },
    {
      id: "invoicing",
      title: "Invoicing",
      guideUrl: "how-to-create-professional-business-invoices.html",
      guideLabel: "How to Create Professional Invoices",
      tasks: [
        "Determine invoicing requirements.",
        "Establish invoice numbering conventions.",
        "Configure payment terms.",
        "Establish payment tracking workflows."
      ]
    },
    {
      id: "customer-management",
      title: "Customer management",
      guideUrl: "do-small-businesses-need-a-crm.html",
      guideLabel: "Do Small Businesses Need a CRM?",
      tasks: [
        "Determine whether CRM software is needed.",
        "Organize customer records.",
        "Establish follow-up workflows."
      ]
    },
    {
      id: "business-documentation",
      title: "Business documentation",
      guideUrl: "how-to-organize-business-documents-digitally.html",
      guideLabel: "How to Organize Business Documents Digitally",
      tasks: [
        "Organize business documents.",
        "Evaluate document management requirements.",
        "Establish appropriate access permissions.",
        "Review electronic signature needs."
      ]
    },
    {
      id: "website-online-presence",
      title: "Website and online presence",
      guideUrl: "how-to-establish-an-online-business-presence.html",
      guideLabel: "How to Establish an Online Business Presence",
      tasks: [
        "Determine website requirements.",
        "Evaluate suitable website platforms.",
        "Organize domain and website access."
      ]
    },
    {
      id: "marketing",
      title: "Marketing",
      guideUrl: "email-marketing-software-for-new-businesses.html",
      guideLabel: "Email Marketing Software for New Businesses",
      tasks: [
        "Determine marketing requirements.",
        "Evaluate email marketing needs.",
        "Establish appropriate consent and communication workflows."
      ]
    },
    {
      id: "productivity",
      title: "Productivity",
      guideUrl: "best-project-management-software-for-small-businesses.html",
      guideLabel: "Best Project Management Software",
      tasks: [
        "Identify project management requirements.",
        "Organize tasks and responsibilities.",
        "Evaluate collaboration tools."
      ]
    },
    {
      id: "security-access",
      title: "Security and access management",
      guideUrl: "business-software-setup-checklist-guide.html",
      guideLabel: "Business Software Setup Guide",
      tasks: [
        "Enable appropriate account security.",
        "Use strong, unique passwords.",
        "Enable multifactor authentication where available.",
        "Review access permissions.",
        "Establish backup procedures."
      ]
    },
    {
      id: "subscription-management",
      title: "Subscription management",
      guideUrl: "small-business-software-cost-guide.html",
      guideLabel: "Small Business Software Cost Guide",
      tasks: [
        "Record software subscriptions.",
        "Review billing frequencies.",
        "Identify unnecessary subscriptions.",
        "Review renewal dates.",
        "Estimate recurring software expenses."
      ]
    }
  ];

  function computeChecklistProgress(checkedSet) {
    let total = 0;
    let completed = 0;
    const byCategory = CHECKLIST_CATEGORIES.map((cat) => {
      const catTotal = cat.tasks.length;
      let catDone = 0;
      cat.tasks.forEach((_, idx) => {
        total += 1;
        const key = `${cat.id}::${idx}`;
        if (checkedSet.has(key)) {
          catDone += 1;
          completed += 1;
        }
      });
      return {
        id: cat.id,
        completed: catDone,
        total: catTotal,
        percent: catTotal > 0 ? Math.round((catDone / catTotal) * 100) : 0
      };
    });
    return {
      completed,
      total,
      percent: total > 0 ? Math.round((completed / total) * 100) : 0,
      byCategory
    };
  }

  function initSoftwareChecklist() {
    const container = document.getElementById("softwareChecklistApp");
    if (!container) return;

    const STORAGE_KEY = "llcprimer_sw_checklist_v1";
    let storageAvailable = true;
    let checkedSet = new Set();

    try {
      const raw = global.localStorage.getItem(STORAGE_KEY);
      if (raw) {
        const parsed = JSON.parse(raw);
        if (Array.isArray(parsed)) checkedSet = new Set(parsed);
      }
    } catch (err) {
      storageAvailable = false;
    }

    function saveState() {
      if (!storageAvailable) return;
      try {
        global.localStorage.setItem(STORAGE_KEY, JSON.stringify(Array.from(checkedSet)));
      } catch (err) {
        storageAvailable = false;
      }
    }

    function updateProgressUI() {
      const stats = computeChecklistProgress(checkedSet);
      const overallText = document.getElementById("checklistOverallText");
      const overallFill = document.getElementById("checklistOverallFill");
      const overallBar = document.getElementById("checklistOverallBar");
      if (overallText) overallText.textContent = `${stats.completed} of ${stats.total} tasks completed (${stats.percent}%)`;
      if (overallFill) overallFill.style.width = `${stats.percent}%`;
      if (overallBar) overallBar.setAttribute("aria-valuenow", String(stats.percent));

      stats.byCategory.forEach((cat) => {
        const el = document.getElementById(`catProg_${cat.id}`);
        if (el) el.textContent = `${cat.completed}/${cat.total} (${cat.percent}%)`;
      });
    }

    const storageNotice = storageAvailable
      ? "Progress is saved locally on your current device only; no checklist data is transmitted externally."
      : "Local browser storage is unavailable in this session; your checklist works normally, but progress will reset when you leave the page.";

    const groupsHtml = CHECKLIST_CATEGORIES.map((cat) => {
      const itemsHtml = cat.tasks.map((task, idx) => {
        const key = `${cat.id}::${idx}`;
        const domId = `chk_${cat.id}_${idx}`;
        const checkedAttr = checkedSet.has(key) ? "checked" : "";
        return `
          <div class="bs-checklist-item">
            <input type="checkbox" id="${domId}" data-key="${escapeHtml(key)}" ${checkedAttr}>
            <label for="${domId}">${escapeHtml(task)}</label>
          </div>
        `;
      }).join("");

      return `
        <section class="bs-checklist-group" aria-labelledby="heading_${cat.id}">
          <div style="display:flex; justify-content:space-between; align-items:center; gap:0.75rem; flex-wrap:wrap; margin-bottom:0.75rem;">
            <div>
              <h2 id="heading_${cat.id}" style="margin:0; font-size:1.15rem; color:#12304A;">${escapeHtml(cat.title)}</h2>
              <a href="${escapeHtml(cat.guideUrl)}" style="font-size:0.82rem; font-weight:600; color:#0E7490;">Related guide: ${escapeHtml(cat.guideLabel)} →</a>
            </div>
            <span class="bs-badge" id="catProg_${cat.id}">0/${cat.tasks.length} (0%)</span>
          </div>
          ${itemsHtml}
        </section>
      `;
    }).join("");

    container.innerHTML = `
      <div style="display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap; margin-bottom:0.75rem;">
        <div>
          <span class="bs-badge">Operational Recommendations</span>
          <div id="checklistOverallText" style="font-weight:800; color:#12304A; margin-top:0.4rem;" aria-live="polite">0 of 39 tasks completed (0%)</div>
        </div>
        <div class="bs-no-print" style="display:flex; gap:0.6rem; flex-wrap:wrap;">
          <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="checklistResetReqBtn">Reset Checklist</button>
          <button type="button" class="bs-btn-sm bs-btn-sm--primary" id="checklistPrintBtn">Print Checklist</button>
        </div>
      </div>

      <div id="checklistOverallBar" class="bs-progress-track" role="progressbar" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100" aria-label="Overall Software Setup Progress">
        <div id="checklistOverallFill" class="bs-progress-fill" style="width:0%"></div>
      </div>

      <div id="checklistResetConfirmBar" class="bs-error-msg bs-no-print" style="display:none; background:#FEF3C7; border-color:#F59E0B; color:#78350F;" role="region" aria-label="Confirm checklist reset">
        <div style="display:flex; justify-content:space-between; align-items:center; gap:0.75rem; flex-wrap:wrap;">
          <span>Reset all checked tasks across all 10 categories?</span>
          <div style="display:flex; gap:0.5rem;">
            <button type="button" class="bs-btn-sm bs-btn-sm--primary" id="checklistConfirmResetBtn">Confirm Reset</button>
            <button type="button" class="bs-btn-sm bs-btn-sm--outline" id="checklistCancelResetBtn">Cancel</button>
          </div>
        </div>
      </div>

      <p style="font-size:0.82rem; color:#475569; margin-bottom:1.25rem;">${escapeHtml(storageNotice)}</p>
      ${groupsHtml}
    `;

    container.querySelectorAll('input[type="checkbox"][data-key]').forEach((box) => {
      box.addEventListener("change", () => {
        const k = box.getAttribute("data-key");
        if (box.checked) checkedSet.add(k);
        else checkedSet.delete(k);
        saveState();
        updateProgressUI();
      });
    });

    const resetReqBtn = document.getElementById("checklistResetReqBtn");
    const confirmBar = document.getElementById("checklistResetConfirmBar");
    const confirmBtn = document.getElementById("checklistConfirmResetBtn");
    const cancelBtn = document.getElementById("checklistCancelResetBtn");
    const printBtn = document.getElementById("checklistPrintBtn");

    if (resetReqBtn && confirmBar) {
      resetReqBtn.addEventListener("click", () => {
        confirmBar.style.display = "block";
      });
    }
    if (cancelBtn && confirmBar) {
      cancelBtn.addEventListener("click", () => {
        confirmBar.style.display = "none";
      });
    }
    if (confirmBtn && confirmBar) {
      confirmBtn.addEventListener("click", () => {
        checkedSet.clear();
        container.querySelectorAll('input[type="checkbox"][data-key]').forEach((b) => {
          b.checked = false;
        });
        saveState();
        updateProgressUI();
        confirmBar.style.display = "none";
      });
    }
    if (printBtn) printBtn.addEventListener("click", () => window.print());

    updateProgressUI();
  }

  /* ========================================================================
     AUTO-INITIALIZE ON DOM READY
     ======================================================================== */
  if (typeof document !== "undefined") {
    document.addEventListener("DOMContentLoaded", () => {
      initSoftwareDirectory();
      initSoftwareFinder();
      initSoftwareCostCalculator();
      initSoftwareChecklist();
    });
  }

  // Export deterministic logic for automated unit testing
  global.LLCPrimerSoftwareTools = {
    calculateEntryCosts,
    calculatePortfolioSummary,
    computeFinderRecommendations,
    computeChecklistProgress,
    CHECKLIST_CATEGORIES
  };

  if (typeof module !== "undefined" && module.exports) {
    module.exports = global.LLCPrimerSoftwareTools;
  }
})(typeof window !== "undefined" ? window : globalThis);
