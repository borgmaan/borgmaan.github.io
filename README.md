# borgmaan.github.io

Personal site for Andrew Borgman: analytics, biostatistics, and decision science.

## What is here

| Path | What it is |
| :--- | :--- |
| `index.html` | One-page site. Hand-written HTML, no framework. |
| `css/site.css` | All styling, including light and dark themes. |
| `cv/` | LaTeX source and compiled public CV. |
| `fonts/` | Self-hosted, subset Fraunces and Inter. Licenses included. |
| `404.html` | A custom 404 with a bad statistics joke. |
| `favicon.svg` | An AB monogram drawn from Fraunces outlines. |
| `apple-touch-icon.png` | 180×180 home-screen icon. |
| `og.png` | 1200×630 social preview card. |
| `robots.txt`, `sitemap.xml` | Crawler basics for a one-page site. |

## Preview locally

```sh
python3 -m http.server 8000
# open http://localhost:8000
```

## Rebuild the CV

```sh
make -C cv          # produces cv/andrew_borgman_cv.pdf
```

Edit `cv/andrew_borgman_cv.tex`. The public PDF deliberately omits a phone number and street address and uses region-level location (West Michigan).

## Deploy

Push to `master`. GitHub Pages serves the repository root and gzips the HTML and CSS.

## Web quality notes

- One HTML file, one CSS file, no JavaScript framework. The only script is a short theme initializer and toggle.
- Fonts are self-hosted and subset to Latin-1, Latin Extended-A, common punctuation, arrows, and the Greek characters on the page. The page makes no third-party requests at load.
- No raster images at load. `og.png` is only fetched by social crawlers.
- `prefers-reduced-motion`, print styles, visible focus states, and a skip link are built in.
- PDF links open in a new tab rather than forcing a download.

If you add content in another script (for example, Chinese or Arabic), extend the font subsets or the browser will fall back to a system font. See `fonts/README.md`.

## Privacy rules for this repo

This is a public site and a public repository, so:

- No street address, phone number, or precise home location.
- Use region-level location only: "West Michigan."
- Professional contact channels only: email, LinkedIn, GitHub, ORCID.
- Keep local drafts and source materials in `tmp/`, which is git-ignored.
- Do not add analytics, tracking pixels, or third-party embeds that collect visitor data.

The page sets no cookies and loads no trackers. Your theme preference is stored in `localStorage`; nothing else is stored. The only outbound requests are the links you click.
