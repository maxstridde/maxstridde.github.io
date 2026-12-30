# maxstridde.de

Personal website of Max Stridde: blog, reading diary, projects. Built with
[Astro](https://astro.build) as a fully static site, hosted on GitHub Pages.

## Commands

| Command           | What it does                                                       |
| ----------------- | ------------------------------------------------------------------ |
| `npm install`     | Install dependencies                                               |
| `npm run dev`     | Dev server at `localhost:4321`                                     |
| `npm run build`   | Build to `dist/` and create the search index (also copied to `public/pagefind` so search works in dev) |
| `npm run preview` | Serve the built site locally                                       |

Pushing to `main` deploys via `.github/workflows/deploy.yml`.

## What the site does

- **Blog** (`/blog/`) with pagination, tags (`/blog/tag/<tag>/`), read time and an RSS feed (`/feed.xml`).
- **Books** (`/books/`) grouped by the year they were finished, with cover, star rating and a review page each.
- **Projects** (`/projects/`) as a card grid.
- **Search** (`/suche/`, or `Cmd/Ctrl + K` from anywhere): static full-text search with [Pagefind](https://pagefind.app), no server.
- **Light and dark mode**: follows the system, the toggle in the nav overrides it and is remembered.
- **Image zoom**: click any image in an article to open it large; `←` / `→` step through the page's images, click or `Esc` closes.
- **Social previews**: every page gets Open Graph tags. A page uses `public/og/<file name>.jpg` if it exists, otherwise `public/og/default.jpg`. The images are generated with `tools/og/` (see `tools/og/NOTES.md`).
- **No external requests**: fonts (Space Grotesk, Inter, Newsreader) and KaTeX are self-hosted.
- Sitemap, `robots.txt`, a 404 page, skip link and visible keyboard focus.

## Where content lives

```
src/content/blog/       one Markdown file per article
src/content/books/      one per book
src/content/projects/   one per project
src/content/pages/      Impressum, Datenschutz, Cookies, Wie funktionierts?
src/assets/img/         images (optimized at build time)
public/og/              social preview images
public/assets/img/hosting/  images hosted for use elsewhere (Anki decks), fixed URLs
```

### Hosting images at a fixed URL

Images in `src/assets/img/` get a new, hashed file name on every build, so
their URL can't be linked from outside. For an image that other places link to
(e.g. the Anki decks), put it in `public/` instead: everything there is copied
unchanged, and its path below `public/` is its URL.

```
public/assets/img/hosting/cibo-essen-preview.jpg
→ https://maxstridde.de/assets/img/hosting/cibo-essen-preview.jpg
```

Add the file, commit and push; it's live after the deploy. Pages CMS uploads
go to `src/assets/img/`, not here: add hosted files with git, or with GitHub's
"Add file → Upload files" in that folder. Never rename or
move a file there: every link to it would break. Don't use these files in
articles: use `src/assets/img/` there, so they get optimized.

**Open todo: hosting upload in Pages CMS.** Add `public/assets/img/hosting/` as a
second media folder in `.pages.yml` (`media` as a list: the current entry
first, named `images`, then one named `hosting` with
`output: /assets/img/hosting`), so hosted images can be uploaded from the
browser. Test after the switch: existing image fields must still upload to
`src/assets/img/`.

The file name is the URL, including capitals and umlauts:
`blog/Mobilität-in-Mailand.md` with `date: 2026-06-14` becomes
`/blog/2026/Mobilität-in-Mailand/`. Renaming a file changes its URL.

Content can also be edited in the browser with [Pages CMS](https://pagescms.org)
(configured in `.pages.yml`).

### Front matter

Blog article:

```yaml
---
title: Hallo Mailand - meine ersten Tage in Italien
date: 2026-03-07
description: Shown in lists, search and link previews.
tags: [italien, bahn]
thumbnail: ../../assets/img/erste-tage/zug.jpg   # preview image in lists
math: true          # optional: load KaTeX styles for this article
read_time: 5        # optional: override the computed read time (minutes)
redirect: /projects/Das-ABC-der-Keyboard-Shortcuts/   # optional: list entry links here instead
---
```

Book: `title`, `author`, `cover`, `publisher`, `released` (year), `started`,
`finished`, `stars`, `categories`. Stars accept halves (`3.5`). The number of
stars is rendered as given, so `stars: 6` shows six stars out of five.

Project: `title`, `description`, `thumbnail`, `importance` (lower comes first),
`redirect` (optional, for projects that live at another URL).

## Markdown features

Everything standard (GitHub-flavoured) Markdown works: headings, lists, links,
tables, blockquotes, footnotes, code. On top of that:

- **Headings**: start sections with `##`. If an article uses `#` anyway, all its
  headings are moved one level down at build time, because the page title is
  already the `<h1>`.
- **Images**: use relative paths (`![Alt text](../../assets/img/...)`), so Astro
  resizes and converts them. Very tall images are capped at 85% of the screen
  height.
- **Captions**: a paragraph that contains only italic text, directly after an
  image, is styled as its caption.

  ```md
  ![Blick aus dem Zugfenster](../../assets/img/erste-tage/zug.jpg)

  _Ausblick aus dem Zug_
  ```

- **Poems**: a fenced block with the language `poem`. A blank line starts a new
  stanza; an italic-only paragraph right after it becomes the caption.

  ````md
  ```poem
  Sein Blick ist vom Vorübergehn der Stäbe
  so müd geworden, daß er nichts mehr hält.
  ```

  _Rainer Maria Rilke_
  ````

- **Key figures**: `big-numbers`, one figure per line. Everything up to the first
  space is the number, the rest is the label. Four look best (2×2).

  ````md
  ```big-numbers
  24 Zugfahrten
  15min Durchschnittliche Verspätung
  ```
  ````

- **Highlight**: `<mark>important</mark>` (`==important==` is not supported).
- **Galleries**: several images in the same paragraph (no blank line between
  them) are laid out as a grid.
- **Math**: with `math: true` in the front matter, `$a^2 + b^2$` renders inline
  and `$$ ... $$` as a block (KaTeX).
- **Code**: fenced blocks are highlighted with Shiki and follow light/dark mode.
  Inline `` `code` `` is good for keys like `Strg + C`.
- **Tabs** (e.g. Windows / Mac): plain HTML in the Markdown file. ARIA roles and
  arrow-key navigation are added by the script in `src/layouts/Base.astro`.

  ```html
  <div class="tabs">
  <div class="tab-btns"><button type="button" class="active">Windows</button><button type="button">Mac</button></div>
  <div class="tab-panel active">

  `Strg + C`

  </div>
  <div class="tab-panel">

  `Cmd + C`

  </div>
  </div>
  ```

- **Wide tables** scroll horizontally on small screens instead of breaking the layout.

## Code layout

```
src/layouts/Base.astro   page shell: head/meta, nav, footer, all client-side JS
src/styles/global.css    the whole design; colours and fonts are tokens at the top
src/components/          PostItem, PostMeta, LatestPosts, Icon
src/lib/blocks.mjs       poem and big-numbers blocks (check: node tools/check-blocks.mjs)
src/lib/posts.ts         post URL, read time, date formatting
src/content.config.ts    front matter schemas
astro.config.mjs         Markdown pipeline (KaTeX, heading demotion, Shiki)
```

Design decisions and their reasons are recorded in `DESIGN.md`.
