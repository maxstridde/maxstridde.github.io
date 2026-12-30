# Design notes

Why the site looks and behaves the way it does. Written during the visual
overhaul of November 2026, so later changes can be
checked against the original reasons instead of guessed at.

## Starting point

Max's brief: make article previews clickable, make mobile good, and make the
site look less "vibecoded" — fewer round corners, more edges.

The audit found a solid base (content collections, optimized images, static
search, small codebase) under a generic surface:

- 6–12px radii and box shadows on cards, thumbnails, buttons, pagination
- a centered teal "Aktuelle Artikel" heading under an `<hr>`
- list thumbnails that were not links
- articles written with `#` headings rendered a second `<h1>` as large as the title
- portrait phone photos about 1100px tall on desktop
- on phones: oversized title, 24px tap targets, dangling "·" when the meta line wrapped
- `'Fira Code'` named in CSS but never loaded (fell back to Courier)
- colour tokens defined three times (light, dark media query, dark attribute)
- no focus styles, no skip link, no marker for the current nav section

## Principles

1. **Edges, not cards.** No border radius (2px on inline code only), no shadows
   (the mobile menu sheet is the exception, it floats over content). Structure
   comes from hairlines and one strong element: a 2px ink rule with a small
   uppercase label (`.section-head`, `.year-heading`, `.label`).
2. **Left-aligned, text first.** Nothing is centered. Lists are narrower than the
   shell so there is calm space on the right.
3. **One accent, used sparingly.** Petrol `#0b5568` for links, the current nav
   item and the active page number. Everything else is ink, muted ink, hairline.
4. **Native before script.** `<details>` menu, `<dialog>` zoom, `light-dark()`
   colours, CSS `:has()` for captions and galleries. All JS lives in one inline
   script in `Base.astro`.
5. **Kept from earlier rounds** (Max's decisions):
   Space Grotesk + Inter, the petrol accent, uncropped desktop thumbnails and
   book covers, the 56rem shell, a burger menu on phones.

## Decisions and reasons

| Decision | Reason |
| --- | --- |
| Colours via `light-dark()` + `color-scheme` | One definition per token instead of three; the theme toggle only sets `color-scheme` through `[data-theme]`. |
| Shiki `defaultColor: 'light-dark()'` | Code blocks follow the same switch without extra CSS. |
| `demoteHeadings` rehype plugin | Older articles start sections with `#`. Shifting them at build time keeps one `<h1>` per page without editing content. Skipped for `content/pages/` (legal pages own their h1). |
| Thumbnail link is `aria-hidden` + `tabindex="-1"` | It duplicates the title link; screen reader and keyboard users get one link per article, mouse and touch users get the bigger target. |
| Mobile list thumbnails cropped to 3:2, project thumbnails 4:3 | Mixed portrait/landscape images made the phone list jumpy and very long. Desktop list thumbnails stay uncropped. |
| Article images: `max-height: 85vh; object-fit: contain` | Caps portrait photos. An earlier `width: auto` version looked the same but caused layout shift (CLS 0.16) because the box had no size until the image loaded. |
| Caption = italic-only paragraph after an image | Works with plain Markdown and Pages CMS, no custom syntax. Ceiling: an intentional italic sentence after an image also shrinks; a remark plugin emitting `<figure>` would be the upgrade. |
| Poems: own serif (Newsreader), block centred, lines left-aligned | The one exception to "nothing is centered". Centring each line would destroy the shared left edge the eye returns to. |
| Article text justified with `hyphens: auto`; poems excluded | Max's call. Without hyphenation, justified German text gets wide gaps. An earlier try at auto-hyphenation broke words badly on phones, so `hyphenate-limit-chars: 6 3 3` now rules out short words and two-letter stubs. The lead stays left-aligned: too short to justify well. |
| Hyphens in titles stay (" - ") | Max's call: the typographic dash reads as AI-written; the hyphen is normal on the web. |
| Books: fixed-height text block, covers bottom-aligned | Covers have different ratios; aligning their bottom edges gives each row a baseline. Titles clamp to two lines, authors to one. |
| `stars: 6` renders six stars and "(6/5)" | Deliberate (Siddhartha). The star count is never clamped. |
| Social icons on the home page under the portrait, and again in the footer | Max's call; the duplication is fine. |
| First list thumbnail `loading="eager"`, fonts preloaded | Lighthouse: the first thumbnail is the largest paint on phones; preloading the two font files removes the reflow when web fonts swap in. |
| Zoom: arrow keys step through `article img`, no visible focus ring on the dialog | The blue frame was the global `:focus-visible` outline landing on the `<dialog>`. Arrow keys make photo posts browsable without closing and reopening. No on-screen arrows or swipe yet. |
| `Cmd/Ctrl + K` navigates to `/suche/` | Common shortcut. A page navigation instead of a modal keeps search to one implementation. |
| Tabs get ARIA roles from script | The tab markup is hand-written HTML inside Markdown; adding roles in one place keeps the content simple. Left/right arrows switch tabs. |
| `redirect` on projects (and posts) | For things that live elsewhere (Eggshell game). Lists link straight to the target; the detail URL still exists and forwards. |

## Verification

- Screenshots of every page type at 1280px and 390px, light and dark; no horizontal overflow.
- Lighthouse (mobile, local preview, 2026-11-09): 100 on performance,
  accessibility, best practices and SEO for home, blog list, two articles, book
  page, projects list and the shortcuts project. The books list scores 99–100
  on performance from run to run.

## Ideas not done

- On-screen previous/next and swipe in the image zoom.
- `<figure>`/`<figcaption>` from a remark plugin instead of the italic convention.
- Metric-matched fallback fonts (would make the preload unnecessary).
- A `redirect` field in `.pages.yml` so it can be set from the CMS.
- Page-by-page comparison with the old al-folio site before cutover.
