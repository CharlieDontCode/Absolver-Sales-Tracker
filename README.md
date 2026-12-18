# Absolver — Steam Sale Archive, Player Pulse & Calendar (2017–2027)

A standalone HTML dashboard documenting every time **Absolver** (Steam App ID `473690`) has been on sale on Steam, from the July 2017 pre-order offer through the **Steam Winter Sale ending January 4, 2027** — plus an **annual birthday countdown**, a toggleable **unofficial 2027 sale forecast** (built around Devolver Digital's publisher sales and Absolver's 10th anniversary), an expandable facts & statistics module (sale statistics, price patterns and player-base analysis) and a small PowerShell tracker that keeps checking the live price. It is published free on **GitHub Pages** at **https://charliedontcode.github.io/Absolver-Sales-Tracker/**, with an included **GitHub Actions workflow** that runs the tracker every day in the cloud at no cost.

**Open `index.html` in any modern browser.** Everything needed for the archive (data, styles, scripts, fonts, chart artwork and player statistics) is embedded in that single file; it works offline. No build step or server is required to view it.

**Cost:** hosting on GitHub Pages and the daily cloud tracker on standard GitHub Actions runners are **free for public repositories**; Steam's price endpoint needs no API key and no payment method is involved. Details are in [Hosting it publicly for free](#hosting-it-publicly-for-free).

---

## What's inside

| File | Purpose |
| --- | --- |
| `index.html` | The full dashboard: hero/live deal card, annual birthday countdown, sale calendar with birthday hats and a toggleable 2027 forecast, ledger, expandable facts & statistics module (overview, patterns, players & sales), sources & credits. Self-contained and works offline. |
| `absolver-steam-sales.csv` | The full 75-period dataset as a spreadsheet-friendly CSV (UTF-8 with BOM). |
| `track-absolver.ps1` | PowerShell tracker: checks Steam's live US price and updates the page's live status. Optional locally; run automatically in the cloud by the included workflow. |
| `tracker-state.json` | Tracker state: last result, recent checks, change log and the known sale end. Seeded with the archive baseline. |
| `tracker-status.js` | Live data read by `index.html` (generated/updated by the tracker and committed by the workflow). |
| `.github/workflows/track-sale.yml` | The free cloud autopilot: a GitHub Actions workflow that runs the tracker daily at 09:17 UTC (plus on demand and on relevant pushes) and commits the refreshed status files, so the hosted page stays live with no PC or server of your own. |
| `.gitattributes`, `.nojekyll` | Deployment helpers for GitHub Pages (line endings; skip Jekyll processing). |
| `README.md` | This file. |

---

## The snapshot at a glance

- **Snapshot:** Steam US storefront (USD), December 17, 2026 · 23:04 UTC. Player data fetched December 18, 2026 (SteamCharts and Steam Web API; live count at December 17, 2026 · 23:54 UTC).
- **75 discount periods:** **73 completed post-release sales**, **1 pre-order offer**, and **1 ongoing Winter Sale**.
- **Current sale:** started **December 17, 2026 at 19:54:13 UTC** — **−90%**, **$2.99** (regular **$29.99**). Steam's US store page says **“SPECIAL PROMOTION! Offer ends January 4”** and SteamDB lists the same promotion end. The sale therefore runs through **January 4, 2027**; the **18:00 UTC** close time is **scheduled/inferred** from Valve's Steamworks Winter Sale 2026 calendar (10:00 Pacific, December 17, 2026 – January 4, 2027), because Steam's page shows only the date. The calendar shades Dec 17, 2026 – Jan 4, 2027 (19 UTC dates across 2026 and 2027) and the ledger labels the end “scheduled”.
- **Time on sale:** **624.9 days** across the 73 completed sales (about 20½ months). Add the 41.5-day pre-order offer and the 17.9-day Winter Sale for **684.4 days** total. The calendar shades **757 UTC dates** in all (partial days count once each).
- **Sale shape:** median **7 days** (mean 8.6 days); longest completed sale 28 days (Jun 11 – Jul 9, 2026); shortest 1.14 days (Oct 22–23, 2024).
- **Discount ladder:** 10% pre-order, then 20%, 33%, 50%, 60%, 75% (first at $7.50, then $7.49), 80% ($5.99), and **90% ($2.99)** since **December 12, 2024**.
- **Recent pattern:** 13 of the last 14 sale periods have been −90% off; the only exception is a five-day −80% sale in July 2026.
- **Seasonality:** Absolver has been discounted in **every December from 2017 through 2026**; 37 of 75 periods began on a Thursday and 71 of 75 began Monday–Thursday.
- **Longest gap between sales:** 112 days, twice — Jul 9 → Oct 29, 2020 and Jul 8 → Oct 28, 2021.
- **Players:** all-time concurrent peak **18,921** (August 2017). Monthly average CCU fell from **1,685.0** in September 2017 to **190.3** in October 2017 (−88.7%). Yearly averages: 2018 **155.2**, 2019 **86.0**, 2020 **70.1**, 2021 **78.5**, 2022 **65.8**, 2023 **36.0**, 2024 **33.4**, 2025 **29.8**, 2026 Jan–Nov **24.8** (−16.9% vs 2025). The 2022–2026 log-linear trend is **−1.64%/month ≈ −18.0%/year**; 2018→2025 CAGR is **−21.0%/year**.
- **Players vs sales:** sale months are noticeably busier than quiet months — 2022–2026 medians are **34.8 vs 23.6** average CCU (+48%) and **101 vs 50** peak (2.0×) — but most sale-start months only lift the monthly average modestly (median 1.04×, mean 1.16× across 59 clean starts) and spikes fade quickly (90%-era median next-month ratio 0.83×, three-month 0.78×). Deeper discounts did not reverse the long decline.
- **Retention proxies:** **60.5%** of owners unlock the first achievement, **29.9%** become an Absolver (49.4% of starters), **21.0%** win a 1v1 duel (70.2% of Absolvers), **7.3%** kill 100 players and **1.1%** master every attack.
- **Birthday countdown & hats:** Absolver launched **August 29, 2017**, so its **10th anniversary is August 29, 2027**. A live countdown sits directly above the calendar and automatically rolls over to the next August 29 after each birthday. Every August 29 cell from 2017 to 2027 carries a birthday-hat mark; the 2027 hat also carries a golden “10”.
- **2027 forecast (unofficial, toggle on/off):** Seven predicted windows, all modelled at **−90% ($2.99)**: late-winter **Jan 29 – Feb 8** (medium-high); Steam Spring Sale **Mar 18–25** (high, official Steam dates); Devolver Digital publisher sale **Jun 10–23** (low-medium, modelled on the June 2026 slot); Steam Summer Sale **Jun 24 – Jul 8** (high, official Steam dates); 10th-anniversary watch **Aug 26 – Sep 2** (speculative); Steam Autumn Sale **Oct 1–8** (low-medium, 2027 dates TBA); Steam Winter Sale **Dec 16–31** (medium, 2027 dates TBA, likely continuing into January 2028). Dashed calendar cells are forecasts, not recorded sales, and are not included in the ledger, CSV or the 75-period counts. Switching **2027 forecast Off** hides the forecast panel, legend entry, 2027 note and all 80 dashed date cells; 2027’s August 29 remains a birthday-hat day.

The 624.9-day “time on sale” figure, the 7-day median and 8.6-day mean cover only completed post-release sales; the pre-order offer and the 17.9-day Winter Sale are broken out separately. The calendar and ledger show all 75 recorded periods and tag both. Forecast windows are separate from those totals.

---

## What's on the page

1. **Hero & live deal card** — current price, discount, start and end; when `tracker-status.js` has fresh data newer than the snapshot it shows that live result instead, and switches to a “Regular price” card when the last check found no discount.
2. **Birthday countdown band (directly above the calendar)** — a big live countdown to Absolver's next birthday on **August 29 at 00:00 UTC**, with days, hours, minutes and seconds. It targets the 10th anniversary (Aug 29, 2027) today and **automatically rolls over to the 11th birthday (Aug 29, 2028) once August 29, 2027 ends** — and so on every year. On the birthday itself it switches to a celebration state and zeroes the clock. The **“Find the birthday hat in the calendar”** link opens 2027 at the calendar.
3. **Calendar (2017–2027)** — **each year is collapsed by default and expands when its header is clicked/tapped** (real `<button>` with `aria-expanded` / `aria-controls`). Clicking a year chip or a year bar opens that year and scrolls to it. Choosing a depth filter (50%+, 75%+, 90%) opens only the years that have matching sales. Every shaded sale day opens a detail dialog with exact UTC times, duration, prices and notes. Birthday hats sit on **August 29 every year** (4 of those dates are also recorded sale days; the other years' hats are clickable birthday notes), with a golden “10” badge on 2027. See **2027 forecast & birthday controls** below for the forecast overlay.
4. **Ledger** — all 75 recorded periods in a chronological table grouped by starting year, with exact UTC start/end timestamps, duration, discount, price, tags and notes. The ongoing Winter Sale row shows its scheduled end and full 17.92-day run. Forecast windows are intentionally not listed here.
5. **Facts & statistics (expandable module, before Sources & credits)** — collapsed by default behind one large `Show facts & statistics` button (`aria-expanded` / `aria-controls`). Its header previews five teaser figures; clicking expands it in place to reveal three blocks with their own “Jump to” links:
   - **The numbers (Overview)** — six headline price statistics and a method note.
   - **Patterns & insights** — December streak, longest gaps, weekday starts, the 90% era, the price ladder and a year-by-year days-on-sale chart.
   - **Players & sales** — four KPI cards, an interactive monthly concurrent-player chart (Since 2022 linear bars / All-time log line, with hover/tap tooltips and a 112-row data table), a yearly-average chart, sale-month vs quiet-month comparisons, an achievement retention funnel, and a “what these numbers can and can't tell us” card.
6. **Sources & credits** — every data source linked, plus the results of the browser API feasibility check and the Devolver Digital / Valve Steamworks inputs used for the 2027 forecast.

Deep links work too: loading or clicking `#facts`, `#overview`, `#insights` or `#players` opens the facts module automatically and scrolls to the right place. `#calendar`, `#ledger`, `#facts` and `#sources` are in the top navigation in page order. The module stays open while you use its charts; closing it also dismisses any pinned chart tooltip.

### 2027 forecast & birthday controls

- **2027 forecast toggle:** a switch in the calendar toolbar, **On by default**. When on it shows the forecast panel above the year chips, the legend entry, the note inside the 2027 year and **80 dashed forecast-date buttons** on the 2027 months. Click it to switch everything off: those dates become ordinary (undimmed) days, except August 29, 2027, which stays a clickable birthday-hat day. The toggle state is announced to screen readers and the month counts / 2027 summary update (e.g. `8 forecast` becomes `—`, or `4 + 3 forecast` becomes `4 days`). Forecast windows never overwrite a recorded sale.
- **Forecast cards:** the panel lists all seven windows with kind, confidence badge, expected cut/price, length and one-line rationale. Clicking a card — or any dashed forecast day — opens a forecast dialog with the full reasoning, evidence bullets, expected discount, modelled status, a source link and **Show 2027 on the calendar**. Previous/Next buttons or ← / → move through the seven forecasts; a **Browse the ledger** shortcut on the first card jumps to the ledger. All forecasts are labelled **unofficial** and **not an announcement** by Valve, Sloclap or Devolver Digital.
- **Forecast colours:** dashed cells use a border/accent per kind — slate blue for Absolver's own late-winter rhythm, ochre for Valve seasonal sales, teal for Devolver Digital, and rose for the 10th-anniversary watch. The fill stays pale and hatched so it can never be mistaken for a solid recorded-sale cell.
- **Birthday marks:** hats are placed on every August 29 (2017–2027), including sale buttons, ordinary birthday buttons and forecast cells. August 29, 2027 has the special golden hat and “10” badge. Recorded sale dialogs that cover an August 29 get a **Covers Nth birthday** tag; clicking a non-sale birthday opens a short birthday note. Hover/focus tooltips explain both hats and forecasts.
- **Annual countdown:** the band above the calendar counts to midnight UTC on August 29, updates every second, switches to a celebration message during August 29 UTC, and resets its target year automatically the next day (2027 → 2028 → …). It does not use any network requests.

### Calendar controls

- **Year headers:** click to expand or collapse. All eleven years (2017–2027) start collapsed on every page load.
- **Depth filters:** All / 50%+ / 75%+ / 90% dim non-matching recorded sale days in the calendar, hide non-matching ledger rows, keep month counts and year summaries in sync, and auto-expand years with matches when you click a filter. Forecast cells (all modelled at −90%) stay visible while the forecast toggle is on.
- **Year chips / year bars:** open the target year and jump to it.
- **Sale dialog:** exact start and end UTC timestamps, duration, discount, prices, tags (including birthday coverage) and notes. Previous/Next buttons or ← / → keys move between periods; “Show in ledger” jumps to the matching table row.
- **Download CSV / Print PDF:** saves the 75-row recorded dataset or opens the print dialog. Printing temporarily clears any filter, expands every year and opens the facts module (so the printed archive includes the numbers and player analysis) and restores your previous view afterwards; the forecast panel/days print only if the forecast toggle is on. Navigation, countdown band and credits sections are hidden in print.
- **Accessibility:** real buttons with descriptive labels, native modal dialogs, proper table headers, skip link, visible focus outlines, reduced-motion support and live announcements for filters, year toggles and the forecast toggle.

---

## 2027 forecast: method, evidence & caveats

The seven forecast windows are **unofficial, rule-based editorial predictions** (hard-coded in the page script), not leaks, scraped future data or announcements. Each assumes the recent **−90% ($2.99)** standard; the expected lengths are modelled ranges, not promises.

| # | Window | Dates shown | Confidence | Basis |
| --- | --- | --- | --- | --- |
| 1 | Late-winter sale window | Jan 29 – Feb 8, 2027 | Medium-high | Every prior Winter Sale (9 of 9) was followed by another Absolver discount 12–42 days later (median ≈ 32 days). In the 90% era: #63 began Jan 27, 2025 (7.00 days) and #69 began Feb 9, 2026 (7.01 days). |
| 2 | Steam Spring Sale | Mar 18–25, 2027 | High | Valve's Steamworks calendar lists these official dates. Absolver joined the last four Spring Sales (2023–2026); the last two were −90% for 10.01 and 7.00 days. A start a few days early is possible (2025 began Mar 10). |
| 3 | Devolver Publisher Sale (modelled) | Jun 10–23, 2027 | Low-medium | Absolver joined all three dated Devolver publisher sales on day one: May 16–23, 2024 (#55, −80%); Sep 18–25, 2025 (#66, −90%); Jun 11–25, 2026 (#71, −90%). 2026 ran 14 days into the eve of Steam's Summer Sale. **2027 Devolver dates are unannounced** — this models a June repeat; Devolver could choose May, September or October. (Devolver also ran an Autumn Sale from Oct 1, 2026, alongside Valve's; #73 ended with it on Oct 8.) |
| 4 | Steam Summer Sale | Jun 24 – Jul 8, 2027 | High | Valve's official Steamworks dates. Absolver had a June/early-July sale every year 2018–2026, including 20.81 days in 2025 and 28.00 days in 2026 at −90%. In 2026 the run started two weeks early with Devolver's sale and continued straight through Summer Sale; if repeated, windows 3 and 4 merge into one continuous run. |
| 5 | 10th-anniversary sale watch | Aug 26 – Sep 2, 2027 | Speculative | Absolver ran Aug 29-timed sales in 2019 (#20, started on the date, −75%), 2022 (#43, started on the date, −80%) and 2024 (#58, Aug 26–Sep 2, covering the birthday, −80%). It skipped anniversary sales in 2020, 2021, 2023, 2025 and 2026. The 10th anniversary (Aug 29, 2027) is a plausible marketing hook, but nothing has been announced. |
| 6 | Steam Autumn Sale (modelled) | Oct 1–8, 2027 | Low-medium | Valve listed 2027 Autumn Sale dates as TBA on Dec 18, 2026. The last two ran Sep 29 – Oct 6, 2025 and Oct 1–8, 2026. Absolver has been on sale every autumn; its 17.01-day 2026 run ended with the Autumn Sale. |
| 7 | Steam Winter Sale (modelled) | Dec 16–31, 2027 | Medium | December is Absolver's only 10-for-10 month (a sale in every December 2017–2026), and recent Winter Sales ran 18–21 days from mid-December into early January at −90%. Valve had not dated Winter 2027 at check time; the dashed cells show the modelled opening stretch only — the likely early-January 2028 tail falls outside this calendar's Dec 31, 2027 edge. |

**How to read it:** confidence labels are subjective editorial ratings; “official Steam dates” means Valve has announced the seasonal event, while Absolver's participation and discount are still forecasts (participation is voluntary). Dates for publisher sales and unannounced Valve events are modelled windows, not exact start/end times. The forecast ignores potential surprises (a publisher anniversary event at another date, a price change, a free weekend or a delisting). Treat it as a planning aid, not a guarantee.

**Birthdays:** August 29 is Absolver's launch date (2017) and is marked with a party-hat icon on every year's calendar. In 2027 the hat is gold and carries a “10” badge for the 10th anniversary. Four August 29 dates coincide with recorded sales (2017 pre-order, 2019, 2022, 2024); the others (2018, 2020, 2021, 2023, 2025, 2026) are clickable birthday notes. The countdown above the calendar counts to **00:00 UTC** on August 29 and recalculates its next target automatically after each birthday (it is presentational and independent of the archival data).

---

## Player analysis: method & caveats

- **Monthly concurrent players:** SteamCharts (`steamcharts.com/app/473690`), monthly average and peak concurrent players from December 2016 to November 2026, fetched December 18, 2026. The chart and calculations use August 2017 – November 2026 (August 2017 is a partial launch month; December 2026 was not yet a complete month).
- **Latest readings:** SteamCharts page when fetched showed 37 players in-game, 24-hour peak 39, all-time peak 18,921, and a Last 30 Days row of 32.72 average, 142 peak, +13.85% vs the prior 30 days. Valve's `GetNumberOfCurrentPlayers` returned 31 at December 17, 2026 · 23:54 UTC.
- **Yearly averages:** mean of that year's monthly average CCU. 2017 covers August–December (launch year, 638.0 average); 2026 covers January–November (24.8). Year-over-year changes compare those windows as labelled.
- **Decay fits:** 2018→2025 compound annual growth rate of yearly averages = −21.0%/yr. Log-linear regression of monthly average CCU from January 2022 to November 2026 gives −1.64%/month, −18.0%/year, half-life 42 months.
- **Sale-start event study:** each distinct month in which a completed, non-pre-order sale began (2018–2026, excluding December 2026 whose month is incomplete) is compared with the median average/peak of the prior three months. August 2018 (free-to-play weekend + 50% off) and April 2020 (COVID-19 lockdown + 75% off) are excluded from the “clean” figures because those spikes were clearly driven by more than a discount. That leaves 59 clean starts; 57 have three months of subsequent data for the fade ratios.
- **Sale months vs quiet months:** months with at least one Absolver sale day vs months with none; medians computed directly from the monthly series for 2022–2026 (46 sale, 13 quiet) and the 90%-off era December 2024 – November 2026 (17 sale, 7 quiet).
- **Achievements:** Valve's `GetGlobalAchievementPercentagesForApp` for all 22 achievements, fetched December 18, 2026; names and descriptions from the Steam Community achievements page. Percentages pool all owners over 2017–2026 and are not cohort retention; hidden/unlisted achievements were checked and all 22 matched.
- **Reviews:** Steam appdetails reports 11,506 total recommendations; the US English store page showed “All Reviews: Mostly Positive (74% of 7,385)” for English reviews and “Recent Reviews: Mostly Positive (70% of 27)” for the last 30 days. These are snapshots and do not give review dates.
- **Important limits:** CCU measures simultaneous players, not owners or monthly active users; monthly averages smooth short sales; Steam-wide seasonal events and platform traffic overlap Absolver sales; correlation is not causation. In the 90%-off era, almost every sale month has the same 90% cut, so “discount depth vs players” mostly separates sale months from non-sale months. SteamSpy (403) and SteamDB (403 Cloudflare) owner estimates were not accessible and were not used.

---

## The live tracker

Browsers cannot call Steam's price API directly from a local file or static page (Steam sends no CORS header, and JSONP is not supported), so a small PowerShell script does the checking instead. **No API key, no third-party service and no administrator rights are required** — only PowerShell (Windows PowerShell 5.1+ locally, or PowerShell 7 on the GitHub Actions runner) and an internet connection.

The page reads `tracker-status.js`. If that file contains a check less than 48 hours old **and** newer than the archive snapshot, the hero card and nav pill switch to live data. If it is old or missing, the page falls back to the baked-in archive snapshot. The tracker keeps the archive itself untouched.

### How the live card behaves

When a fresh check exists, the hero card shows the current cut and price, the start time of the running sale, the latest check time and which Steam storefront it came from. When the sale ends and a fresh check reports regular price, the hero switches to “Regular price” while the archive below remains available; if the latest check is older than 48 hours, the hero falls back to the snapshot.

### State files

`tracker-state.json` (pretty-printed) and `tracker-status.js` (`window.ABSOVER_TRACKER = {...};`, UTF-8 without BOM) hold the same object:

| Field | Meaning |
| --- | --- |
| `schema` | `1` |
| `lastCheckedAt` | UTC time of the latest check |
| `onSale`, `discountPercent` | Latest live price state |
| `finalFormatted`, `finalPrice` | Current price text and cents |
| `initialFormatted`, `regularPrice` | Regular price text and cents |
| `currency` | `USD` |
| `saleSince` | UTC start of the running sale (or `null`) |
| `saleEnd` | Scheduled UTC end for a known promotion (`2027-01-04T18:00:00Z` for the Winter Sale 2026), else `null` |
| `checkCount` | Total checks recorded since the baseline |
| `history` | Last 14 checks: `{ at, onSale, discountPercent, price, regular }` |
| `events` | Last 20 changes: `{ at, type, message }` |

The committed state is seeded with the archive snapshot check and refreshed automatically by the included GitHub Actions workflow. The page opens in live mode whenever the latest check is under 48 hours old; once a check is older than that, the page shows the archive snapshot until the next run.

---

## API feasibility check (browser vs server)

Tested on December 18, 2026 from the browser and then server-side. **None of the free price/player APIs can be called directly from a browser page**, so nothing on `index.html` depends on a live third-party fetch.

| Service / endpoint | Browser `fetch()` | Server-side result | Notes |
| --- | --- | --- | --- |
| ITAD official API `api.isthereanydeal.com/games/history/v2` | Blocked (CORS) | `403 {"error":"Missing api key"}`; fake key → invalid/expired | Free API key required; still no `Access-Control-Allow-Origin` |
| ITAD official search API | Blocked (CORS) | Requires API key | Not browser-callable |
| ITAD internal `isthereanydeal.com/api/history/config/{gid}/` | Blocked (CORS) | `400 Invalid session token` without token; works only with token from history page | No CORS header; server-side/session use only |
| ITAD history page | Blocked (CORS) | `200` HTML containing session token | Not usable as a browser API |
| SteamDB app/charts pages | Blocked (CORS) | `403` (Cloudflare) | No public API; scraped only as a link/reference |
| SteamDB `/api/GetGraph/?appid=473690&type=players` | Blocked (CORS) | `410` JSON `{success:false,_:true}` | Not available |
| Steam `store.steampowered.com/api/appdetails` | Blocked (CORS) | `200` JSON | JSON but no ACAO; used by the PowerShell tracker |
| Steam store page | Blocked (CORS) | `200` HTML; contains `SPECIAL PROMOTION! Offer ends January 4` | Used server-side for sale-end confirmation |
| Steam Web API `GetNumberOfCurrentPlayers` | Blocked (CORS) | `200` JSON (`31` at check) | No ACAO; used server-side for the snapshot |
| Steam Web API `GetGlobalAchievementPercentagesForApp` | Blocked (CORS) | `200` JSON (22 achievements) | No ACAO; used server-side |
| Steam Community reviews / achievements pages | Blocked (CORS) | `200` HTML | Scraped server-side for descriptions/review summary; legacy `appreviews` JSON now 302-redirects to the store |
| SteamSpy `api.php` | Blocked (CORS) | `403` Cloudflare | Not usable |
| SteamCharts app page | Blocked (CORS) | `200` HTML | Scraped server-side for monthly table |

**Conclusion:** the page is self-contained static HTML. Live price checks run outside the browser (local PowerShell, or the included GitHub Actions workflow). If you have an ITAD API key, its official API can be used server-side, but not from browser JavaScript.

---

## Hosting it publicly for free

The folder is a plain static site (no server code, no database, no build step), so free static hosting works. All links are relative (`index.html` loads `tracker-status.js` from the same folder), so uploading the whole folder works as-is. The live site is at **https://charliedontcode.github.io/Absolver-Sales-Tracker/**; the steps below record how the free setup works and how to recreate it.

### What it costs: $0

| Item | What this project uses | Cost |
| --- | --- | --- |
| GitHub Pages | one public repository, static files only (GitHub's soft limits: 1 GB site, 100 GB bandwidth/month, 10 builds/hour) | **Free** |
| Daily tracker | standard `ubuntu-latest` GitHub Actions runner, one short job per day (roughly 15 minutes of runner time a month) | **Free** for public repositories |
| Steam price check | public `appdetails` endpoint, no API key | **Free** |
| Price/player data | already baked into `index.html`; no paid data API is called at runtime | **Free** |
| Server / database / secrets | none needed | **Free** |
| Web address | default `https://<your-username>.github.io/<repo>/` over HTTPS | **Free** |

A public repository on GitHub's free plan includes both Pages and standard Actions minutes without a payment method. You do **not** need a custom domain, a paid API key, a VPS, a database, or any billing information. A custom domain is optional and would be the only thing that could cost money — skip it to stay at $0.

### Option A — GitHub Pages + free daily cloud tracker (recommended)

1. **Create a public repository** on GitHub, for example `absolver-sale-tracker`. Keep it public (Pages on the free plan requires a public repository).
2. **Push everything, including the hidden `.github` folder.** The workflow only exists on GitHub if `.github/workflows/track-sale.yml` is committed. Open PowerShell in the folder and run:
   ```powershell
   cd C:\Users\user\absolver-sale-tracker
   git init
   git add -A
   git commit -m "Publish Absolver sale archive"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<repo>.git
   git push -u origin main
   ```
   If Git says it does not know who you are, set your identity once with `git config --global user.name "Your Name"` and `git config --global user.email "you@example.com"`. GitHub will ask you to sign in the first time you push. (GitHub Desktop also works: add this folder as a repository, publish it as public, then push.)
3. **Turn on Pages:** repository **Settings → Pages → Build and deployment → Source: Deploy from a branch → Branch: `main` / `(root)` → Save**. After a minute or two the site is live at `https://<your-username>.github.io/<repo>/`.
4. **Let the workflow save its checks:** **Settings → Actions → General → Workflow permissions → Read and write permissions → Save.** The workflow's `permissions: contents: write` lets it commit the refreshed `tracker-status.js` and `tracker-state.json`. Without this setting the commit step is rejected (the workflow can still read the price, but it cannot publish the result).
5. **Check it once:** open the **Actions** tab → **Track Absolver Steam sale** → **Run workflow**. A green run creates a commit like “Update Absolver sale tracker status”; Pages then redeploys and the live status is visible to every visitor. Future checks run automatically every day at **09:17 UTC** (and whenever `track-absolver.ps1` or the workflow file is pushed).
6. **If a scheduled run ever stops:** GitHub disables schedules after 60 days without repository activity; open **Actions** and run the workflow once, or push any commit. You can change the `cron` line in `.github/workflows/track-sale.yml` if 09:17 UTC is not the time you want.

**How this keeps the page current:** the workflow runs on GitHub's servers, not in the visitor's browser and not on your PC. Each run calls Steam's public endpoint, writes the new status files, commits them, and GitHub Pages serves the updated static files. The page treats a check as live only when it is under 48 hours old and newer than the baked-in archive snapshot; otherwise it deliberately falls back to the snapshot. When the Winter Sale ends, the first check after the sale sees no discount and flips the hero card to “Regular price”; when a later sale begins, the next check flips it back to the new discount.

### Option B — Cloudflare Pages or Netlify Drop (static only, free)

- **Cloudflare Pages:** create a free account, **Workers & Pages → Create → Pages → Upload assets**, drag the folder, deploy; free `*.pages.dev` subdomain.
- **Netlify Drop:** drag the folder onto Netlify Drop for an instant free HTTPS URL; claim it to keep it.

These hosts do not read `.github/workflows`, so there is **no free daily cloud check** there unless you add your own scheduled job or keep running the local Windows tracker and re-uploading the two state files. Once `tracker-status.js` is more than 48 hours old, the page falls back to the archive snapshot.

---

## Data & method

- **Sale history:** Absolver's Steam price history via IsThereAnyDeal (`isthereanydeal.com/game/absolver/history/`), US storefront, USD, retrieved December 18, 2026 using ITAD's session-token history service. ITAD records 151 Steam price changes from July 19, 2017 to December 17, 2026.
- **Current price & promotion:** Valve's Steam `appdetails` API (`appids=473690&cc=us&l=english`) checked December 17, 2026 · 23:04 UTC: `$29.99` initial, `$2.99` final, −90%, USD. The Absolver US store page (`store.steampowered.com/app/473690/?cc=us&l=english`) returns `SPECIAL PROMOTION! Offer ends January 4` inside `p.game_purchase_discount_countdown`; `price_overview` itself has no end field. Steam's official 2026 Winter Sale schedule (Valve's Steamworks calendar, as published by multiple outlets such as metakgames.com, teczpert.com and freegg.gg) runs **December 17, 2026 10:00 PT – January 4, 2027 10:00 PT**, which is **18:00 UTC**; that schedule supplies the end time used for period #75.
- **How periods are built:** consecutive Steam price entries with a discount are merged into one period. Each completed period starts at the exact recorded change timestamp and ends at the first timestamp the price returned to regular. Period #75 is the live Winter Sale; its start is ITAD-recorded (Dec 17, 2026 19:54:13 UTC) and its end is the announced Steam promotion end rather than a logged price reversion, so its metadata carries `endSource: "scheduled"`.
- **Timestamps** are UTC. Source change times reflect when the discount/price change was recorded; Steam store updates can lag by seconds to a few minutes. Calendar days are UTC dates touched by a sale — a sale that starts or ends partway through a UTC day still counts as one shaded day, so shaded-day counts (757 total) are larger than exact elapsed durations (684.4 days of completed + ongoing + pre-order time).
- **Scope:** US storefront, USD. Regional prices, package/bundle discounts and other stores are not included.
- **Pre-order offer:** period #1 (July 19 – August 29, 2017, −10%, $26.99) was a pre-order discount before the August 29, 2017 launch. It is included as a documented discount period, visually separated with hatching and a `PRE-ORDER` tag; post-release statistics exclude it where noted.
- **Winter Sale 2026 (period #75):** starts December 17, 2026 at 19:54:13 UTC, −90%, $2.99, ends **January 4, 2027 at 18:00 UTC** (scheduled; 17.92 days). It crosses New Year and appears in both the 2026 and 2027 calendar blocks.
- **Price ladder note:** 75%-off sales were $7.50 for the first one (February 2019, rounded from $7.4975) and $7.49 for the 18 that followed (May 2019 onward). Every −90% sale has been $2.99.
- **Player data:** SteamCharts monthly chart (fetched December 18, 2026), Valve `GetNumberOfCurrentPlayers` (31 at December 17, 2026 · 23:54 UTC), Valve `GetGlobalAchievementPercentagesForApp` (22 achievements), Steam Community achievements page and Steam store page/appdetails review summary. See the player analysis section above for definitions and caveats.
- **2027 forecast inputs:** Valve's Steamworks upcoming-events calendar (official 2027 Spring Sale Mar 18–25 and Summer Sale Jun 24 – Jul 8; Autumn and Winter listed as TBA when checked Dec 18, 2026); dated Devolver Digital publisher sales (15th Anniversary Steam Publisher Sale May 16–23, 2024; Publisher Sale Sep 18–25, 2025; 2026 Publisher Sale Jun 11–25, 2026; Autumn Sale from Oct 1, 2026); and Absolver's recorded 75-period history above. Forecasting rules, confidence labels and caveats are documented in the forecast section; forecast windows are not added to the ledger, CSV or the 75 recorded periods.
- **Birthdays:** Sloclap/Steam release date August 29, 2017. Birthday hats are rendered on August 29 for each calendar year 2017–2027 (sale buttons, forecast cells or clickable birthday-note buttons) and do not alter sale data. The countdown uses the visitor's clock, targeting midnight UTC on the next August 29; its static no-script fallback (254 days, 00:00:00) is replaced by live values as soon as the page loads.
- **Artwork & fonts:** Absolver's Steam library artwork (© Sloclap / Devolver Digital) embedded as a data URI. Bodoni Moda, Manrope and IBM Plex Mono from Google Fonts (SIL Open Font License) embedded as base64 WOFF2. Icons and the birthday-hat SVG are original inline SVG.

### CSV columns

`sale_id, type, status, start_utc, end_utc, duration_days, discount_percent, sale_price_usd, regular_price_usd, notes`

`type` is `preorder`, `sale` or `ongoing`; `status` is `completed` or `ongoing`. All 75 rows include end and duration; row 75 has `status = ongoing`, `end_utc = 2027-01-04T18:00:00Z`, `duration_days = 17.92` and a note explaining that the date is Steam's promotion end and the time follows Valve's Winter Sale schedule. The browser's **Download CSV** button generates the same 75-row data live. Forecast windows are deliberately excluded from the CSV because they are not recorded sales; their reasoning is in the calendar panel and above.

---

## Notes & disclaimer

- The archive data is a fixed snapshot (December 17–18, 2026). New sales after the Winter Sale appear in the tracker's live status (powered by `tracker-status.js`) until the archive is rebuilt from an updated ITAD log; the builder script is not included in this distribution.
- The tracker (local script or GitHub Actions workflow) updates only `tracker-status.js` / `tracker-state.json`; `index.html` itself is not rewritten. The included GitHub Actions workflow runs in the cloud on GitHub and commits refreshed status files automatically.
- All player metrics are proxies from public concurrent-player and achievement data, not official sales or player-base disclosures. Rounded figures may differ slightly from raw values; percentages may not sum to 100%.
- Absolver is © Sloclap, published by Devolver Digital. Steam, SteamDB, IsThereAnyDeal and SteamCharts are trademarks or services of their respective owners. This is an independent, unofficial archive and is not affiliated with or endorsed by any of them. Game names and artwork belong to their respective owners.
- The **2027 sale forecast is unofficial editorial analysis**, not an announcement by Valve, Sloclap or Devolver Digital; predicted windows, discounts and lengths may be wrong, and publisher participation in Valve events is voluntary. Birthday hats mark August 29 each year as a presentational anniversary device (release day in 2017; 10th anniversary in 2027).

### Source links

- IsThereAnyDeal — Absolver price history: <https://isthereanydeal.com/game/absolver/history/>
- Valve Steamworks — upcoming Steam sales & fests (2027 dates): <https://partner.steamgames.com/doc/marketing/upcoming_events?l=english>
- Devolver Digital — 15th Anniversary Steam Publisher Sale (May 16–23, 2024): <https://devolverdigital.com/propaganda/devolvers-15th-anniversary-steam-publisher-sale>
- Steam store — Absolver (released Aug 29, 2017; US storefront): <https://store.steampowered.com/app/473690/>
- Steam Web API — current players: <https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=473690>
- Steam Web API — global achievement percentages: <https://api.steampowered.com/ISteamUserStats/GetGlobalAchievementPercentagesForApp/v0002/?gameid=473690&format=json>
- Steam Community — achievements: <https://steamcommunity.com/achievements/473690>
- SteamCharts — Absolver player chart: <https://steamcharts.com/app/473690>
- SteamDB (reference only; blocks automated access): <https://steamdb.info/app/473690/>
- 2026 Steam Winter Sale schedule sources used for the 10:00 Pacific close: <https://metakgames.com/steam-winter-sale-2026>, <https://teczpert.com/steam-winter-sale-2026>, <https://freegg.gg/steam-winter-sale-2026>
