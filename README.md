# 🍁 Every Tax Break — Canada

A weekend side project: every tax break in the Canadian Income Tax Act on one page, with what each one can save you, when it closes, and the CRA line it comes from.

**Live:** [everytaxbreak-canada.vercel.app](https://everytaxbreak-canada.vercel.app)

## Why

I came across [everytaxbreak.com](https://everytaxbreak.com/) (the US version) and loved how easy it made a pretty dense subject. Nothing like it existed for Canada, so I built one for the 2026 tax year.

## What it does

- Lists the federal tax breaks for 2026 and plots them on a log scale by how much they're worth
- Lets you pick your province or territory to see its own credits and Basic Personal Amount
- Shows the key CRA deadlines in a timeline (Dec 31, the RRSP deadline, Apr 30, and more)
- Filters by who you are (employee, self-employed, parent, homeowner, retiree, and so on) and by topic
- Lets you save breaks to a personal list in your browser
- Gives each break a detail view with steps, the forms you need, and common pitfalls
- Serves the data as Markdown and JSON so AI agents can use it too

## Data endpoints

| Path | What's there |
| --- | --- |
| [`/breaks.md`](https://everytaxbreak-canada.vercel.app/breaks.md) | Every federal break as Markdown |
| [`/breaks.json`](https://everytaxbreak-canada.vercel.app/breaks.json) | Full dataset with steps, forms, and pitfalls |
| [`/provinces.json`](https://everytaxbreak-canada.vercel.app/provinces.json) | Provincial and territorial rules for all 13 jurisdictions |
| [`/llms.txt`](https://everytaxbreak-canada.vercel.app/llms.txt) | Index for LLMs and agents |

## Stack

Deliberately boring: one static `index.html` with plain HTML, CSS, and JS, no framework and no build step, hosted on Vercel.

## Run it locally

```bash
npm start   # serves ./public with `npx serve`
```

Deploy with `npx vercel --prod`.

## Notes

- `RESEARCH_PLAN.md` holds my working notes on how each US provision maps to the Income Tax Act and CRA T1 lines.
- **This is not tax advice.** I'm not an accountant, and the numbers can be wrong or go out of date. Check with the CRA or a professional before you act on anything here.
- Found a mistake or a missing break? Please open an issue or a PR.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
