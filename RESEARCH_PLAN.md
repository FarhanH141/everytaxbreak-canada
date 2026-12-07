# EveryTaxBreak Canada — 1:1 Format & Architecture Specification (Grounded in CRA & ITA Data)

## 1. Exact Structural & Visual Parity with everytaxbreak.com
- **Color Palette & CSS Variables**:
  - `--bg: #E4E6E9` (warm newsprint/industrial grey background)
  - `--face: #F4F5F6` (elevated plate surface)
  - `--ink: #000` (stark black rules, text, and tick marks)
  - `--muted: #585D65` (secondary metadata and descriptions)
  - `--rule: #C3C8CE`, `--hair: #D3D7DC` (1px borders and row dividers)
  - `--acc: #FF4A00`, `--accText: #C93A00` (signature safety-orange indicator needle, active dots, and "New in 2025–2026 law" badges)
  - `--f: Barlow, system-ui, sans-serif` (`400`, `600`, `700`) and `--c: "Barlow Condensed", Barlow, system-ui, sans-serif` (`600`) for all large figures, ruler labels, and deadline rail counts.
- **Top Bar (`.bar`)**:
  - Exact 26x26 black rounded-rect SVG logo with white ruler ticks and `#FF4A00` vertical indicator line + `Every Tax Break` (`Canada` edition).
  - Top navigation links (`.links`): `All breaks`, `A to Z`, `December 31`, `March 2 (RRSP)`, `For your agent`, and `My list` (with orange count badge `<b id="mine-count"></b>`).
- **Hero & Interactive Logarithmic Dollar Scale (`.hero`, `.plate.scale`, `.ruler`, `#rsvg`, `window.RUL`)**:
  - `h1`: `"Every tax break in the Act."`
  - `.lede`: `"All 45 ways to pay less federal tax in Canada in 2026, each with what it can save, its deadline and the Income Tax Act section or CRA line it comes from. Pick your province or territory for its own. 19 close on December 31."`
  - Logarithmic SVG ruler (`$100` to `$3M` scale) plotting every break with a dollar figure as stacked black/orange squares (`<rect>`), with animated sweep on load, hover synchronization with the rows below, and click-to-open the break's full datasheet view.
- **Deadlines Rail (`.rail`)**:
  - 7-column horizontal timeline with circular nodes on a `2px solid #000` top border:
    1. `Today` (`open breaks`)
    2. `Dec 31` (`close, in 24 days` — calendar year-end cutoffs: FHSA, TFSA, donations, HATC, MHRTC, childcare, tax-loss selling, etc.)
    3. `Mar 2` (`RRSP first-60-days deadline`)
    4. `Apr 30` (`T1 filing & balance owing deadline`)
    5. `Jun 15` (`Self-employed T1 filing deadline`)
    6. `Dec 15` (`Final quarterly tax instalment`)
    7. `Enrolment` (`Employer group benefits & pension open enrolment`)
- **Sticky Filter Bar (`.stick > .fx`), "Who you are" Keys (`.who > .key`), 5-Column More Filters Panel (`.panel`), and Topics Bar (`.topics`)**:
  - Search input (`#q`) supporting keywords, CRA line numbers (`Line 20800`, `31270`), or Income Tax Act sections (`ITA 110.6`, `section 118`).
  - Province/Territory dropdown (`#st`): `Federal only` + all 13 provinces and territories (`AB`, `BC`, `MB`, `NB`, `NL`, `NT`, `NS`, `NU`, `ON`, `PE`, `QC`, `SK`, `YT`). Selecting a province reveals the `#stsec` provincial breaks block above the federal rows AND injects provincial notes (`.stn`) onto matching federal rows.
  - Sort dropdown (`#sort`): `Worth most first`, `Soonest deadline`, `A to Z`, `By ITA section / CRA line`.
  - `More filters` button (`#more`) expanding `.panel` (`Kind`, `Done by`, `When`, `Worth up to`, and toggle switches `New in 2025–2026 law` and `Hide ended`).
  - `Who you are` pill strip (`.who`): `Full-time job`, `Self-employed or side hustle`, `Founder / CCPC`, `Stock options`, `Investor`, `High earner`, `First-time buyer`, `Homeowner`, `Landlord`, `Parent`, `Caregiver or DTC`, `I give`, `Retired or 65+`, `Newcomer / cross-border`, `Moving provinces`, `Trades or educator`, `Northern resident`, `Student`.
  - `Topics` tab bar (`.topics`): `All`, `A full-time job`, `Working for yourself`, `Investing`, `Registered accounts`, `Health & disability`, `Kids and family`, `Your home`, `Rentals`, `Giving`, `CCPCs and startups`, `Moving and cross-border`, `Estates and trusts`, `Every year`, `Special cases`.
- **The 3-Column Sheet (`#rows.plate.sheet`)**:
  - Columns: `On the scale` (`96px` mini gauge `.g` with `--p` percentage and orange right marker, or dashed `.g.d`), `Break` (`.nm` title, `.ds` description, `.tags` metadata, `.stn` provincial note), and `Up to, a year` (`140px` `.upto` with condensed figure + `<em>` basis + bottom-right `.sv` bookmark `Save` button).
  - Includes active breaks AND ended breaks at the bottom (`.it.ended` with `<b class="x">Ended</b>`).
- **Full Break Detail Page View (`.bp` with `.datasheet`, `.dial`, `.facts`, `.cols`, `.steps`, `.side`)**:
  - Clicking any break opens the exact detail page format from `everytaxbreak.com/solo-401k`: breadcrumb, title, lede, one-line answer, deadline flag, `.plate.datasheet` (with big condensed figure, rank `#X of Y`, mini SVG scale ruler, and 6-cell `.facts` grid), numbered `How to do it` steps, `What you need`, `Watch out for`, `Questions` (`dl.qa`), `Related breaks` (`.rel`), and the right sidebar (`Have your agent do it` with `Copy the prompt`, `Open in Claude`, `Open in ChatGPT`, `copy its rules as Markdown`, plus `Save to my list`).
- **In-Page Views for Top Nav Links (`All breaks`, `A to Z`, `December 31`, `For your agent`, `My list`)**:
  - All top nav links and footer links switch cleanly in-page (so nothing breaks in Canvas or static hosting) while updating the URL hash/state.
- **"Sold as tax breaks, but they don't work" (`.myths`)**:
  - 16 Canadian social-media/promoter tax myths debunked with exact CRA and Income Tax Act links (`canada.ca`).
- **"Hand it to your agent" Dark Band (`#agent.band.dark`) & Questions FAQ (`.faq`) & 4-Column Sitemap Footer (`.sitemap`)**.

## 2. Grounded Canadian Tax Break Figures (Backed by Canada.ca Tool Outputs)
- **SR&ED Investment Tax Credit (CCPC 35% enhanced rate)**: `ITA s. 127(5) / Form T661` — Up to `$2,100,000` (35% refundable ITC on `$6,000,000` expenditure limit for tax years beginning after Dec 15, 2024; `$1,050,000` on `$3,000,000` prior limit).
- **Immediate Expensing Incentive (CCPC Capital Cost Allowance)**: `ITA Reg. 1100` — Up to `$346,500` tax deferral value (`$1,050,000` additional first-year CCA deduction on eligible capital property up to `$2,550,000` vs `$1,500,000`).
- **Lifetime Capital Gains Exemption (LCGE — QSBC Shares & Farming/Fishing)**: `Line 25400 / ITA s. 110.6` — Up to `$206,250` (at 50% inclusion and 33% top federal rate on `$1,250,000` of capital gains, or `$625,000` taxable capital gain deduction).
- **Principal Residence Exemption (PRE)**: `Line 12700 / Form T2091(IND) / ITA s. 40(2)(b)` — Up to `$165,000` (illustratively on `$1,000,000` home gain at 50% inclusion and 33% top federal rate; uncapped in law).
- **First-Time Home Buyers' GST Relief on New Homes**: `Excise Tax Act / Budget 2025` — Up to `$50,000` (100% GST relief on newly built homes up to `$1,000,000`; partial relief `$1M–$1.5M`).
- **Small Business Deduction (CCPC 9% Federal Rate vs 15% General Rate)**: `ITA s. 125` — Up to `$30,000` a year (6 percentage point reduction on the first `$500,000` of active business income).
- **Home Buyers' Plan ($60,000 RRSP Withdrawal)**: `Form T1036 / ITA s. 146.01` — Up to `$19,800` in upfront tax-sheltered down-payment liquidity (`$60,000` withdrawal limit, increased from `$35,000`).
- **RRSP Contribution Limit ($33,810 in 2026)**: `Line 20800 / ITA s. 146` — Up to `$11,157` a year (at 33% top federal rate on the `$33,810` 2026 RRSP dollar limit; `$32,490` in 2025; `$35,390` in 2027).
- **Spousal or Common-Law Partner RRSP**: `Line 20800 / Form T1032` — Up to `$11,157` a year (deducted at the contributor's 33% top rate on up to `$33,810`, taxed later at the lower-income spouse's rate after 3 calendar years).
- **Defined Benefit RPP / Individual Pension Plan (IPP) Maximum Accrual**: `Line 20700 / ITA s. 147.2` — Up to `$11,680` a year (at 33% top federal rate on the 2026 money-purchase/DB limit of `$35,390` / `$3,932.22` per year of service).
- **Child Care Expenses Deduction (Form T778)**: `Line 21400 / ITA s. 63` — Up to `$7,920` (for three children under 7 at `$8,000` each = `$24,000` at 33%, or `$2,640` per child under 7; `$5,000` ages 7–16; `$11,000` DTC-eligible child).
- **Multigenerational Home Renovation Tax Credit (MHRTC)**: `Line 45355 / ITA s. 122.92` — Up to `$7,250` (14.5% refundable credit on up to `$50,000` in secondary unit renovation costs).
- **RDSP Canada Disability Savings Grant & Bond**: `ITA s. 146.4 / CDSA` — Up to `$4,500` a year (`$3,500` annual grant at 300%/200% match + `$1,000` annual bond; `$70,000` lifetime grant and `$20,000` lifetime bond).
- **Northern Residents Residency & Travel Deductions**: `Line 25500 / Form T2222 / ITA s. 110.7` — Up to `$2,650` (at 33% federal rate on `$8,030` annual residency deduction at `$22.00/day` in Zone A, plus travel benefits).
- **Adoption Expenses Tax Credit**: `Line 31300 / ITA s. 118.01` — Up to `$2,741` (14% of the `$19,580` federal maximum per child; `$2,839` at 14.5% in 2025).
- **Home Accessibility Expenses (HATC)**: `Line 31285 / ITA s. 118.041` — Up to `$2,800` (14% of up to `$20,000` in qualifying accessibility renovations; `$2,900` at 14.5% in 2025).
- **First Home Savings Account (FHSA)**: `Line 20805 / Schedule 15 / ITA s. 146.6` — Up to `$2,640` a year (at 33% top federal rate on `$8,000` annual room, or `$5,280` with `$8,000` carry-forward; `$40,000` lifetime limit).
- **Canada Training Credit (CTC)**: `Line 45350 / Schedule 11 / ITA s. 122.91` — Up to `$2,500` (50% of eligible tuition up to the `$5,000` lifetime CTCL accumulated at `$250/year` from ages 26 to 65).
- **Basic Personal Amount (BPA)**: `Line 30000 / ITA s. 118(1)(c)` — Up to `$2,303` (14.0% on `$16,452` max federal BPA in 2026; `$2,339` at 14.5% on `$16,129` in 2025).
- **Spouse or Common-Law Partner Amount / Eligible Dependant Amount**: `Line 30300 / Line 30400 / Schedule 5` — Up to `$2,303` (14.0% on up to `$16,452` in 2026; `$16,129` in 2025).
- **Disability Tax Credit (DTC)**: `Line 31600 / Line 31800 / Form T2201` — Up to `$2,247` for a child under 18 (14% of `$16,052` = `$10,138` base + `$5,914` supplement) or `$1,419` for an adult (`$10,138` base).
- **Home Buyers' Amount (HBTC)**: `Line 31270 / ITA s. 118.05` — Up to `$1,400` in 2026 (`$1,450` in 2025 at 14.5% on the `$10,000` claim amount).
- **Age Amount (65+)**: `Line 30100 / ITA s. 118(2)` — Up to `$1,264` (14% on `$9,028` max claim amount; `$1,309` at 14.5% in 2025).
- **Canada Caregiver Amount (Infirm Dependant 18+ / Child Under 18)**: `Lines 30425, 30450, 30500 / Schedule 5` — Up to `$1,204` per adult dependant (`$8,601` max) or `$376` per infirm child under 18 (`$2,687`).
- **Volunteer Firefighters' & Search and Rescue Volunteers' Amount**: `Line 31220 / Line 31240` — Up to `$840` in 2026 (`$870` in 2025 on the `$6,000` claim amount for 200+ volunteer hours).
- **RESP Canada Education Savings Grant (CESG)**: `CESA / ITA s. 146.1` — Up to `$500` a year (`$1,000` with carry-forward; 20% federal match on `$2,500` annual contribution up to `$7,200` lifetime grant and `$50,000` contribution cap).
- **CPP/QPP Enhanced & CPP2 Contributions Deduction**: `Line 22215 / Schedule 8` — Up to `$372` (at 33% top federal rate on `$1,127` enhanced CPP including `$416` max 2026 CPP2 on earnings between YMPE `$74,600` and YAMPE `$85,000`).
- **Pension Income Amount**: `Line 31400 / ITA s. 118(3)` — Up to `$280` (`14%` of `$2,000` eligible pension/annuity income; `$560` for a couple via Form T1032 pension splitting).
- **Eligible Educator School Supply Tax Credit**: `Lines 46800 & 46900 / ITA s. 122.9` — Up to `$250` (25% refundable credit on up to `$1,000` of classroom consumables and durable goods).
- **Canada Employment Amount**: `Line 31260 / ITA s. 118(10)` — Up to `$206` (14% of `$1,471` maximum claim amount).
