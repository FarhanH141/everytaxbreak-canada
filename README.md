# Every Tax Break Canada (`everytaxbreak-canada`)

A 1:1 Canadian edition of [everytaxbreak.com](https://everytaxbreak.com/) built on the exact layout, typography (`Barlow` + `Barlow Condensed`), logarithmic SVG dollar scale (`#rsvg`), 7-stop CRA deadlines rail, provincial/territorial selector (`provinces.json`), and agent-ready Markdown/JSON endpoints (`breaks.md`, `breaks.json`, `llms.txt`).

## Included Files
- `RESEARCH_PLAN.md` — Full tax & UI architecture specification mapping US IRC sections to Canadian Income Tax Act (ITA) sections and CRA T1 General 5-digit lines (2025 & 2026 rules, Bill C-4 14.0% lowest federal rate, 2.0% indexing).
- `public/index.html` — Self-contained application matching `everytaxbreak.com`.
- `public/breaks.md` — Agent-readable Markdown catalog of all 45 Canadian federal tax breaks.
- `public/breaks.json` — Structured JSON catalog with step-by-step instructions, required CRA forms, and pitfalls.
- `public/provinces.json` — Provincial & territorial rules and Line 58040 Basic Personal Amounts for all 13 Canadian jurisdictions.
- `public/llms.txt` — LLM & AI agent discovery index.
- `vercel.json` & `package.json` & `deploy.sh` — Zero-config Vercel deployment configuration.

## Quick Push to GitHub & Deploy to Vercel

```bash
# Option A: One-command script (uses GitHub CLI + Vercel CLI)
./deploy.sh everytaxbreak-canada

# Option B: Manual Git + Vercel commands
git remote add origin https://github.com/<your-username>/everytaxbreak-canada.git
git push -u origin main
npx vercel --prod
```
